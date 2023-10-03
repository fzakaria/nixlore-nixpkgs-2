From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uboot-builder: enable uboot support for rpi4
Date: Tue, 03 Oct 2023 18:53:53 +0000
Message-ID: <257981.c1745541659@nixpkgs.nixlore.dev>
In-Reply-To: <257981@nixpkgs.nixlore.dev>
References: <257981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257981#issuecomment-1745541659
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`boot.loader.raspberryPi.uboot.enable` hasn't been needed and hasn't "worked" as expected on NixOS ARM images on any image generated since mid-2019.

The current expectation is to enable the [`boot.loader.generic-extlinux-compatible`](https://search.nixos.org/options?channel=unstable&query=boot.loader.generic-extlinux-compatible) options on all U-Boot using ARM systems, which includes the Raspberry Pi.
