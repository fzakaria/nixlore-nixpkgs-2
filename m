From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Wed, 24 Apr 2024 11:57:23 +0000
Message-ID: <260754.c2074773728@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2074773728
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You've already got `boot.kernelPackages = pkgs.linuxPackages_rpi4`. RPi5 works with the rpi4 kernel in unstable branch (not 23.11 branch though).
