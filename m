From: "mirrexagon" <mirrexagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ubootRockPro64/ubootRock64: Combined SD/MMC image and SPI image
Date: Mon, 25 Apr 2022 00:09:16 +0000
Message-ID: <146725.c1107946595@nixpkgs.nixlore.dev>
In-Reply-To: <146725@nixpkgs.nixlore.dev>
References: <146725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146725#issuecomment-1107946595
X-GitHub-Login: mirrexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for disappearing for a few months. I am finally able to work on this again.

I've sent some RFC patches to U-Boot to generate SD/MMC and SPI images with binman, to get some feedback on this approach: https://lists.denx.de/pipermail/u-boot/2022-April/482378.html

Hopefully I can eventually get them to a point where they are accepted, then we can move forward with this (by either applying the patches here, or upgrading to a release of U-Boot that includes them whenever that comes).

@samueldr I CCed you on the patch emails in case you wanted to follow them.
