From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ubootRockPro64/ubootRock64: Combined SD/MMC image and SPI image
Date: Sat, 20 Nov 2021 06:48:35 +0000
Message-ID: <146725.rc753642917@nixpkgs.nixlore.dev>
In-Reply-To: <146725.rc753627218@nixpkgs.nixlore.dev>
References: <146725@nixpkgs.nixlore.dev> <146725.rc753627218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146725#discussion_r753642917
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -424,7 +418,6 @@ in {
>    };

I believe if you cherry-pick it into your PRit would keep author information intact and be okay; "even better" if you cherry-pick it "before" your own changes I suppose(?)

(I also left notes about a different platform's instability with OSS ram training, if it can help test things out...)
