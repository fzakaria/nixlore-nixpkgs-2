From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Fri, 01 Sep 2023 19:57:24 +0000
Message-ID: <249464.rc1313458092@nixpkgs.nixlore.dev>
In-Reply-To: <249464.patch.0baca7e30ea4@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.patch.0baca7e30ea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1313458092
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pcbnew-transition/default.nix b/pkgs/development/python-modules/pcbnew-transition/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "pcbnewTransition"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Library that allows you to support both, KiCAD 5 and KiCAD 6 in your plugins";

from their readme i gather they support KiCad 7 too, which is what we have
(and i'd probably fix their capitalization of `KiCad` if i'm abridging their description)
