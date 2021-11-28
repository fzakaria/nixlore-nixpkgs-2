From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Sun, 28 Nov 2021 10:47:29 +0000
Message-ID: <147557.rc757877553@nixpkgs.nixlore.dev>
In-Reply-To: <147557.rc757834890@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev> <147557.rc757834890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#discussion_r757877553
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2857,9 +2857,6 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Security AppKit CoreServices;
>      electron = electron_13;
>    };
> -  element-desktop-wayland = element-desktop.override {

Well we probably can't avoid it getting released with 21.11 so that will be a stable release.

The alias should just be a wrapper that sets the environment variable, no biggie.
