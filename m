From: "kayhide" <kayhide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xcrysden: 1.6.2
Date: Sun, 26 Feb 2023 14:56:52 +0000
Message-ID: <218239.rc1118100337@nixpkgs.nixlore.dev>
In-Reply-To: <218239.rc1118020818@nixpkgs.nixlore.dev>
References: <218239@nixpkgs.nixlore.dev> <218239.rc1118020818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218239#discussion_r1118100337
X-GitHub-Login: kayhide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/xcrysden/default.nix b/pkgs/applications/science/chemistry/xcrysden/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +}:
> +
> +let
> +  bwidget = rec {
> +    ver = "1.9.13";
> +    tgz = "bwidget-${ver}.tar.gz";
> +    src = fetchurl {
> +      url = "http://sourceforge.net/projects/tcllib/files/BWidget/${ver}/${tgz}";

Done at https://github.com/NixOS/nixpkgs/pull/218239/commits/66a91f278a97e4fb991d1411a6066fca40a5d354#diff-f59da3f9121929af98b7e2d8fd1b933b7e2a8fdbd2c6f2b5bcb338685f4d292eR15
(rebased).
