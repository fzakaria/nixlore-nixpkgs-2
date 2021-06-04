From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootRockPro64: Fix boot hanging
Date: Fri, 04 Jun 2021 21:13:42 +0000
Message-ID: <125730.c855000535@nixpkgs.nixlore.dev>
In-Reply-To: <125730@nixpkgs.nixlore.dev>
References: <125730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125730#issuecomment-855000535
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know about this.

This will break USB keyboard support entirely for the RockPro64. Which means selecting an alternate generation to boot from will be needlessly harder.

~~The [upstream report](https://lists.denx.de/pipermail/u-boot/2021-January/438098.html) states this is an issue for the Pinebook Pro too. I have had no such issues with the Pinebook Pro.~~

It is also unclear whether this was a ~2021.01-era issue only, and fixed in 2021.04, or not.

Do you have more details to look at?
