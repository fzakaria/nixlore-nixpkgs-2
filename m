From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbeans: 12.1 -> 12.2
Date: Tue, 08 Dec 2020 16:20:37 +0000
Message-ID: <106300.rc538558385@nixpkgs.nixlore.dev>
In-Reply-To: <106300.patch.a9616e521f6d@nixpkgs.nixlore.dev>
References: <106300@nixpkgs.nixlore.dev> <106300.patch.a9616e521f6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106300#discussion_r538558385
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/netbeans/default.nix b/pkgs/applications/editors/netbeans/default.nix
> @@ -19,14 +19,16 @@ stdenv.mkDerivation {
> [...]
>    };
>  
>    buildCommand = ''
>      # Unpack and perform some path patching.
>      unzip $src
>      patchShebangs .
>  
> +    rm netbeans/bin/*.exe

Its generally helpful to add a short comment that explains the "why" for something like this. In this case it's not important enough for another review iteration though.
