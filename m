From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdrop: 2018-11-13 -> 2020-05-14
Date: Mon, 10 Aug 2020 15:18:08 +0000
Message-ID: <94985.rc467978061@nixpkgs.nixlore.dev>
In-Reply-To: <94985.patch.fedff54be3c9@nixpkgs.nixlore.dev>
References: <94985@nixpkgs.nixlore.dev> <94985.patch.fedff54be3c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94985#discussion_r467978061
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tdrop/default.nix b/pkgs/applications/misc/tdrop/default.nix
> @@ -1,31 +1,41 @@
> [...]
>    '';
>  
>    nativeBuildInputs = [ makeWrapper ];
>  
>    meta = with stdenv.lib; {
>      description = "A Glorified WM-Independent Dropdown Creator";
> -    homepage = "https://github.com/noctuid/tdrop";
> +    homepage = https://github.com/noctuid/tdrop;

Unquoted URLs are deprecated.
