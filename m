From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-kernels: 5.19.1 -> 5.19.2
Date: Fri, 19 Aug 2022 14:02:03 +0000
Message-ID: <187126.c1220718137@nixpkgs.nixlore.dev>
In-Reply-To: <187126@nixpkgs.nixlore.dev>
References: <187126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187126#issuecomment-1220718137
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello driver maintainers!

Upstream kernel 5.19  is breaking drivers:
* rtl8189fs: @puffnfresh
* rtl8814au: @lassulus #187496
* rtl8821au: @plchldr
* rtl8821ce: @hhm @ivar
* rtl8821cu: @contrun
* rtl88x2bu: @ralith #187457

Would be nice to have packages updated to avoid driver being marked as broken.
