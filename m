From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pure-maps: init at 2.6.0
Date: Mon, 22 Feb 2021 07:49:42 +0000
Message-ID: <107836.c783166797@nixpkgs.nixlore.dev>
In-Reply-To: <107836@nixpkgs.nixlore.dev>
References: <107836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107836#issuecomment-783166797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 107836` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

5 packages built:

- mapbox-gl-native
- mapbox-gl-qml
- nemo-qml-plugin-dbus
- pure-maps
- s2geometry

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

pure-maps:

Unused argument: `mapbox-gl-native`.
Near pkgs/applications/misc/pure-maps/default.nix:3:25:
```
  |
3 | , nemo-qml-plugin-dbus, mapbox-gl-native, mapbox-gl-qml, s2geometry
  |                         ^
```
