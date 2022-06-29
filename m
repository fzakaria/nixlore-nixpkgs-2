From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qremotecontrol-server: 2.4.1 -> unstable-2014-11-05, use Qt5
Date: Wed, 29 Jun 2022 14:01:15 +0000
Message-ID: <177662.rc909674723@nixpkgs.nixlore.dev>
In-Reply-To: <177662.patch.a102efba924d@nixpkgs.nixlore.dev>
References: <177662@nixpkgs.nixlore.dev> <177662.patch.a102efba924d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177662#discussion_r909674723
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/qremotecontrol-server/default.nix b/pkgs/servers/misc/qremotecontrol-server/default.nix
> @@ -1,21 +1,35 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/project/qrc/${version}/qremotecontrol-${version}.tar.bz2";
> -    sha256 = "07hzc9959a56b49jgmcv8ry8b9sppklvqs9kns3qjj3v9d22nbrp";
> +  src = fetchgit {
> +    url = "https://git.code.sf.net/p/qrc/gitcode";
> +    rev = "8f1c55eac10ac8af974c3c20157d90ef57f7308a";
> +    sha256 = "sha256-AfFScec5/emG/f+yc5Zn37USIEWzGP/sBifE6Kx8d0E=";

I get
```
error: hash mismatch in fixed-output derivation '/nix/store/0c2dp4khkq58hpy350f4q2qqiaqmpznb-gitcode-8f1c55e.drv':
         specified: sha256-AfFScec5/emG/f+yc5Zn37USIEWzGP/sBifE6Kx8d0E=
            got:    sha256-fdUiuW5mdXWewvrJ2LKuEnB2qrPPALSg/cjOEBnc5YY=
```
:thinking:
