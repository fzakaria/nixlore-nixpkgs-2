From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openmw: 0.46 -> 0.47
Date: Tue, 09 Nov 2021 20:02:23 +0000
Message-ID: <144798.rc745970740@nixpkgs.nixlore.dev>
In-Reply-To: <144798.rc745661012@nixpkgs.nixlore.dev>
References: <144798@nixpkgs.nixlore.dev> <144798.rc745661012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144798#discussion_r745970740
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

I don't know. I'll probably take a look at that later, but seeing there are other software that depend on bullet, and that it seems to be a major new version, I plan to make another PR dedicated to this.
