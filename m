From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ubootRockPro64/ubootRock64: Combined SD/MMC image and SPI image
Date: Sat, 20 Nov 2021 03:26:35 +0000
Message-ID: <146725.rc753627218@nixpkgs.nixlore.dev>
In-Reply-To: <146725.patch.9e340c65de96@nixpkgs.nixlore.dev>
References: <146725@nixpkgs.nixlore.dev> <146725.patch.9e340c65de96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146725#discussion_r753627218
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -424,7 +418,6 @@ in {
>    };

Is the proprietary ram training still required here? I have no idea if the Rock64 situation improved since. (And don't have the hardware to test.)

* * *

Can the SPI image be built, like it is now for RockPro64?
