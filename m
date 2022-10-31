From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linux_xanmod: update and drop obsolete
Date: Mon, 31 Oct 2022 20:25:19 +0000
Message-ID: <198818.c1297640374@nixpkgs.nixlore.dev>
In-Reply-To: <198818@nixpkgs.nixlore.dev>
References: <198818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198818#issuecomment-1297640374
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just noticed that MGLRU is not enabled with the resulting config, both options are enabled in the xanmod [defconfig](https://github.com/xanmod/linux/blob/6.0/CONFIGS/xanmod/gcc/config_x86-64-v1#L1159), we should enable them.
LRU_GEN = y
LRU_GEN_ENABLED = y
