From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod: only apply fix for removed options on tt variant
Date: Tue, 23 Aug 2022 14:28:23 +0000
Message-ID: <186091.c1224156539@nixpkgs.nixlore.dev>
In-Reply-To: <186091@nixpkgs.nixlore.dev>
References: <186091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186091#issuecomment-1224156539
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`HZ_500` should be a nop, as `HZ` is explicitly set for these kernels, see https://github.com/torvalds/linux/search?q=HZ_500
