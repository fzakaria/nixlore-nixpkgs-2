From: "ElXreno" <ElXreno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod: only apply fix for removed options on tt variant
Date: Tue, 23 Aug 2022 14:24:15 +0000
Message-ID: <186091.c1224150918@nixpkgs.nixlore.dev>
In-Reply-To: <186091@nixpkgs.nixlore.dev>
References: <186091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186091#issuecomment-1224150918
X-GitHub-Login: ElXreno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion, `HZ_500` should only be removed for the `tt` variant, the other variants still use it.
References: [tt variant](https://github.com/xanmod/linux/blob/5.15-tt/CONFIGS/xanmod/gcc/config#L510) | [stable variant](https://github.com/xanmod/linux/blob/5.18/CONFIGS/xanmod/gcc/config_x86-64#L521) | [edge variant](https://github.com/xanmod/linux/blob/5.19/CONFIGS/xanmod/gcc/config_x86-64#L513)
