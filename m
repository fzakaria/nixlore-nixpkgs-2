From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix some recent issues with the iso image
Date: Mon, 14 Aug 2023 23:57:25 +0000
Message-ID: <249218.rc1294069668@nixpkgs.nixlore.dev>
In-Reply-To: <249218.patch.2de1bd778ccc@nixpkgs.nixlore.dev>
References: <249218@nixpkgs.nixlore.dev> <249218.patch.2de1bd778ccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249218#discussion_r1294069668
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -185,33 +188,25 @@ let
>        # So instead we'll list a lot of possibly valid modes :/

These changes are quite orthogonal to the actual fixes, but were made when testing on other devices.

Note that it is not a good idea to enable 2K and 4K class resolutions, as the menu will be a teeny tiny little thing.

If there are other resolutions that should be added, assuming `auto` doesn't catch them, feel free to open a PR with them!
