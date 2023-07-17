From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.detectron2: cleanup
Date: Mon, 17 Jul 2023 15:03:25 +0000
Message-ID: <243873.rc1265505159@nixpkgs.nixlore.dev>
In-Reply-To: <243873.patch.c58a147c50f8@nixpkgs.nixlore.dev>
References: <243873@nixpkgs.nixlore.dev> <243873.patch.c58a147c50f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243873#discussion_r1265505159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/detectron2/default.nix b/pkgs/development/python-modules/detectron2/default.nix
> @@ -43,25 +49,23 @@ let
> [...]
>      rev = "v${version}";
>      sha256 = "1w6cgvc8r2lwr72yxicls650jr46nriv1csivp2va9k1km8jx2sf";
>    };
>  
>    nativeBuildInputs = [
>      pythonRelaxDepsHook
>      ninja
> +    which

Shouldn't the build have failed if that was required before?
