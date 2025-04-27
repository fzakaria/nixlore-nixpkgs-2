From: "yemouu" <yemouu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: config.zswap
Date: Sun, 27 Apr 2025 20:11:58 +0000
Message-ID: <119244.c2833621636@nixpkgs.nixlore.dev>
In-Reply-To: <119244@nixpkgs.nixlore.dev>
References: <119244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119244#issuecomment-2833621636
X-GitHub-Login: yemouu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think zswap is configurable with `sysctl`. `sysctl` seems to only be for `/proc/sys` while zswap is configured through `/sys/module/zswap/parameters`
