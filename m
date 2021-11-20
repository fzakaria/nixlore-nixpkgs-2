From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ubootRockPro64/ubootRock64: Combined SD/MMC image and SPI image
Date: Sat, 20 Nov 2021 05:42:38 +0000
Message-ID: <146725.rc753637792@nixpkgs.nixlore.dev>
In-Reply-To: <146725.rc753627218@nixpkgs.nixlore.dev>
References: <146725@nixpkgs.nixlore.dev> <146725.rc753627218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146725#discussion_r753637792
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -424,7 +418,6 @@ in {
>    };

If you are able to boot and log in, that probably indicates that the problem is fixed, since it used to crash during boot. My Rock64 seems to have hardware problems, so I wasn't able to test #145506
