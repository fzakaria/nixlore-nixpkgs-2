From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: add Librecomputer CC custom build
Date: Sat, 12 Nov 2022 22:15:23 +0000
Message-ID: <200863.c1312583116@nixpkgs.nixlore.dev>
In-Reply-To: <200863@nixpkgs.nixlore.dev>
References: <200863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200863#issuecomment-1312583116
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One note, specific to this vendor: while *we shouldn't need to package any U-Boot*, this particular board is an outlier. It's because there is no built-in dedicated or dedicated-enough storage for the platform firmware. E.g. no SPI flash, and eMMC is optional [and detachable]. Though it might still be preferable to use their U-Boot build as they are built with expectation that UEFI boot can be used, and e.g. ships an updated device tree built-in.
