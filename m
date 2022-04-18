From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bottles: 2022.4.14-trento -> 2022.4.14-trento-1
Date: Mon, 18 Apr 2022 11:16:37 +0000
Message-ID: <168853.rc852049637@nixpkgs.nixlore.dev>
In-Reply-To: <168853.patch.4f7de0169b89@nixpkgs.nixlore.dev>
References: <168853@nixpkgs.nixlore.dev> <168853.patch.4f7de0169b89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168853#discussion_r852049637
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
> @@ -20,8 +20,8 @@ let
>  in
>  python3Packages.buildPythonApplication rec {
>    pname = "bottles";
> -  version = "2022.4.14-trento";
> -  sha256 = "0kjc1w8x4d6g2lx8x8isa2vnwacyjlh9lldf14wn4b118hsw85zs";
> +  version = "2022.4.14-trento-1";

https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=bottles#n37

Matches with the current version in AUR (that is "official" as far I understood from the website).
