From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patsh: init at 0.1.3
Date: Sun, 27 Nov 2022 19:28:12 +0000
Message-ID: <203279.rc1032997867@nixpkgs.nixlore.dev>
In-Reply-To: <203279.patch.3e3f5eba2cd9@nixpkgs.nixlore.dev>
References: <203279@nixpkgs.nixlore.dev> <203279.patch.3e3f5eba2cd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203279#discussion_r1032997867
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/sx/default.nix b/pkgs/tools/X11/sx/default.nix
> @@ -1,12 +1,11 @@
> [...]
>  , fetchFromGitHub
> -, resholve
> +, patsh
>  , xorg
>  }:
>  
> -resholve.mkDerivation rec {
> +stdenv.mkDerivation rec {

`stdenvNoCC` maybe?
