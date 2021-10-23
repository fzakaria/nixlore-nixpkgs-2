From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Sat, 23 Oct 2021 14:57:28 +0000
Message-ID: <126411.rc734979213@nixpkgs.nixlore.dev>
In-Reply-To: <126411.rc734716314@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.rc734716314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r734979213
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/groonga/default.nix b/pkgs/servers/search/groonga/default.nix
> @@ -14,12 +15,19 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-oBABhMKLezjPeHkWfqesy+ze+CPnWfmS17vCKC7fWEU=";
>    };
>  
> +  preConfigure = ''
> +    rm version
> +    aclocal
> +  '';

Build seems to have worked fine.
