From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uboot: add ubootNanoPCT4 for NanoPC-T4
Date: Mon, 01 Feb 2021 16:25:05 +0000
Message-ID: <111034.c770979987@nixpkgs.nixlore.dev>
In-Reply-To: <111034@nixpkgs.nixlore.dev>
References: <111034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111034#issuecomment-770979987
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this works btw. I got NixOS running on my NanoPC-T4 yesterday using the uboot images provided by @tmountain which I assume were build using this derivation. The NVMe drive is not detected, but that [appears to be a kernel driver issue](https://github.com/rockchip-linux/kernel/issues/116) and is separate from uboot.
