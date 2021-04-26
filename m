From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Mon, 26 Apr 2021 20:07:24 +0000
Message-ID: <120479.rc620611983@nixpkgs.nixlore.dev>
In-Reply-To: <120479.rc620601512@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.rc620601512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r620611983
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4011,6 +4013,18 @@ in {
> [...]
>  
> +  mapbox-earcut = callPackage ../development/python-modules/mapbox-earcut { };
> +
> +  mapsplotlib = callPackage ../development/python-modules/mapsplotlib { };
> +
> +  marionette_driver = callPackage ../development/python-modules/marionette-harness/marionette_driver.nix { };
> +
> +  marionette-harness = callPackage ../development/python-modules/marionette-harness { };

hmmm, yes there was a merge of master into this branch. but i don't understand where this comes from. I didn't touch marionette*
