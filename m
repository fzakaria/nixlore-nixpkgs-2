From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openmw: 0.46 -> 0.47
Date: Wed, 10 Nov 2021 17:03:07 +0000
Message-ID: <144798.rc746799777@nixpkgs.nixlore.dev>
In-Reply-To: <144798.rc745661012@nixpkgs.nixlore.dev>
References: <144798@nixpkgs.nixlore.dev> <144798.rc745661012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144798#discussion_r746799777
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openmw/default.nix b/pkgs/games/openmw/default.nix
> @@ -13,56 +13,75 @@
> [...]
> +        repo = "osg";
> +        rev = "bbe61c3bc510a4f5bb4aea21cce506519c2d24e6";
> +        sha256 = "sha256-t3smLqstp7wWfi9HXJoBCek+3acqt/ySBYF8RJOG6Mo=";
> +      };
> +    });
> +
> +  bullet_openmw = bullet.overrideDerivation (old: rec {
> +    version = "3.17";

Well, it seems updating the library doesn't cause any build failure nor cause runtime failure on vdrift or stuntrally. I'll open a different PR for it,
