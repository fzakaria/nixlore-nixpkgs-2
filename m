From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Sun, 28 Nov 2021 03:36:17 +0000
Message-ID: <147557.rc757838258@nixpkgs.nixlore.dev>
In-Reply-To: <147557.rc757834890@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev> <147557.rc757834890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#discussion_r757838258
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2857,9 +2857,6 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Security AppKit CoreServices;
>      electron = electron_13;
>    };
> -  element-desktop-wayland = element-desktop.override {

If it hasn't been in a stable release then it doesn't need an alias so check that first
