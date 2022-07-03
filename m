From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uboot: init (firmwareOdroidC2/C4, ubootOdroidC4) Hardkernel's Odroid C4 and Odroid C2 board support, drop Armbian dependency
Date: Sun, 03 Jul 2022 15:45:31 +0000
Message-ID: <101454.c1173124576@nixpkgs.nixlore.dev>
In-Reply-To: <101454@nixpkgs.nixlore.dev>
References: <101454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101454#issuecomment-1173124576
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another report: this works great on my HC4. Thanks to everyone who worked on this.

I built u-boot with the instructions [here](https://nixos.wiki/wiki/NixOS_on_ARM/ODROID-HC4), which refer to samueldr's repo, but it looks like it's the same code rebased.

Using nixos 22.05 with stock kernel, currently 5.15.49. SATA works. I have not verified HDMI or UART.
