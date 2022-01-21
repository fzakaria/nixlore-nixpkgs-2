From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: add Olimex A64 OLinuXino
Date: Fri, 21 Jan 2022 17:53:53 +0000
Message-ID: <156034.r859863603@nixpkgs.nixlore.dev>
In-Reply-To: <156034@nixpkgs.nixlore.dev>
References: <156034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156034#pullrequestreview-859863603
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm giving the chance for others to chime in about this question:

> Does it matter that this builds only the `emmc` defconfig?

I **assume** that even without eMMC, it would work just fine for end-users. The only difference would be the availability of a non-working boot entry... Which would be just as annoying as an SD card boot entry when you don't have an SD card inserted. Which means: not annoying.

Reviewed-by: samueldr <samueldr@users.noreply.github.com>
