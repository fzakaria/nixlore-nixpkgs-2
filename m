From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uboot: init (firmwareOdroidC2/C4, ubootOdroidC4) Hardkernel's Odroid C4 and Odroid C2 board support, drop Armbian dependency
Date: Wed, 06 Jan 2021 23:33:57 +0000
Message-ID: <101454.r563102982@nixpkgs.nixlore.dev>
In-Reply-To: <101454@nixpkgs.nixlore.dev>
References: <101454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101454#pullrequestreview-563102982
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

After changing the u-boot source hash (see inline comment) and erasing petitboot from the SPI flash as described [here](https://www.armbian.com/odroid-hc4/), this successfully booted on my Odroid HC4 (compatible with Odroid C4).

Thank you!
