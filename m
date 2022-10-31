From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linux_xanmod: update and drop obsolete
Date: Mon, 31 Oct 2022 21:01:36 +0000
Message-ID: <198818.c1297680709@nixpkgs.nixlore.dev>
In-Reply-To: <198818@nixpkgs.nixlore.dev>
References: <198818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198818#issuecomment-1297680709
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another change should be:
 HZ = 500
 HZ_1000 = n
 HZ_500 = y
 https://github.com/xanmod/linux-patches/blob/master/linux-6.0.y-xanmod/xanmod/0008-XANMOD-kconfig-add-500Hz-timer-interrupt-kernel-conf.patch
 https://github.com/xanmod/linux/blob/6.0/CONFIGS/xanmod/gcc/config_x86-64-v1#L515
