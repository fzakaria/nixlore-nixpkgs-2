From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod: only apply fix for removed options on tt variant
Date: Thu, 11 Aug 2022 14:07:38 +0000
Message-ID: <186091.c1212038633@nixpkgs.nixlore.dev>
In-Reply-To: <186091@nixpkgs.nixlore.dev>
References: <186091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186091#issuecomment-1212038633
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am pretty sure that the same can be done for: SCHED_CORE PREEMPT_VOLUNTARY PREEMPT NO_HZ_FULL They either have the opposite value or they are not present at all in: https://github.com/xanmod/linux/blob/5.18/CONFIGS/xanmod/gcc/config_x86-64

Further checked https://github.com/xanmod/linux/blob/5.15-tt/CONFIGS/xanmod/gcc/config and https://github.com/xanmod/linux/blob/5.15/CONFIGS/xanmod/gcc/config, looks like they can just be removed.
