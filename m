From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Gnome 3.38.4 updates
Date: Fri, 12 Mar 2021 22:47:29 +0000
Message-ID: <116050.rc593492883@nixpkgs.nixlore.dev>
In-Reply-To: <116050.patch.f3a69abc1930@nixpkgs.nixlore.dev>
References: <116050@nixpkgs.nixlore.dev> <116050.patch.f3a69abc1930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116050#discussion_r593492883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gupnp/default.nix b/pkgs/development/libraries/gupnp/default.nix
> @@ -20,36 +20,15 @@
> [...]
> -
> -    # fix deadlock in gupnp-igd tests
> -    (fetchpatch {
> -      url = "https://gitlab.gnome.org/GNOME/gupnp/commit/d208562657f62b34759896ca9e974bd582d1f963.patch";
> -      sha256 = "02kzsb4glxhgb1npf6qqgafiki0ws75sly5h470431mihc6sgp4f";
> -    })
> -    # fix breakage in gupnp-igd tests
> -    (fetchpatch {

Please remove fetchpatch from inputs.
