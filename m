From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Mathematica: refactored
Date: Mon, 09 May 2022 09:49:45 +0000
Message-ID: <172136.rc867835149@nixpkgs.nixlore.dev>
In-Reply-To: <172136.rc867820443@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev> <172136.rc867820443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136#discussion_r867835149
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/10.nix b/pkgs/applications/science/math/mathematica/10.nix
> @@ -14,6 +15,7 @@
>  , xorg
>  , libxml2
>  , libuuid
> +, ...

This (and the other ellipses) can't be deleted because there _are_ other arguments passed in. `default.nix` now contains the superset of all arguments from `9.nix`, `10.nix`, `11.nix`, and `generic.nix`, all combined together.
