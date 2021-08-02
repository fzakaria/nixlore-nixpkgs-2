From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc/drivers: deprecate phases
Date: Mon, 02 Aug 2021 19:21:59 +0000
Message-ID: <132446.rc681213961@nixpkgs.nixlore.dev>
In-Reply-To: <132446.patch.2ab5a84bac03@nixpkgs.nixlore.dev>
References: <132446@nixpkgs.nixlore.dev> <132446.patch.2ab5a84bac03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132446#discussion_r681213961
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/sundtek/default.nix b/pkgs/misc/drivers/sundtek/default.nix
> @@ -10,18 +10,19 @@ let
> [...]
> +    else "15y6r5w306pcq4g1rn9f7vf70f3a7qhq237ngaf0wxh2nr0aamxp";
>  
>  in
>    stdenv.mkDerivation {
>      src = fetchurl {
>        url = "http://www.sundtek.de/media/netinst/${platform}/installer.tar.gz";
> -      sha256 = "15y6r5w306pcq4g1rn9f7vf70f3a7qhq237ngaf0wxh2nr0aamxp";
> +      sha256 = sha256;

can someone tell me how this worked before?
