From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: allow bigger kernels to boot on raspberry pi
Date: Mon, 11 Jan 2021 03:26:04 +0000
Message-ID: <108975.c757605613@nixpkgs.nixlore.dev>
In-Reply-To: <108975@nixpkgs.nixlore.dev>
References: <108975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108975#issuecomment-757605613
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are understanding of "mainline defconfig Linux". They know it exists, and gets bigger.

Just to re-iterate, here is _the_ patch @lopsided98 contributed, if you want to see the reception:

 - https://patchwork.ozlabs.org/project/uboot/patch/20191203054006.1822512-1-benwolsieffer@gmail.com/

(Though it was reviewed by the Rockchip... maintainer? )

You might want to ask them their opinion about sizes, and what they think it should be increased to.
