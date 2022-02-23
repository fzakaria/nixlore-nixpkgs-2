From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moltenvk: 1.1.7 -> 1.1.8
Date: Wed, 23 Feb 2022 23:43:06 +0000
Message-ID: <161546.c1049336984@nixpkgs.nixlore.dev>
In-Reply-To: <161546@nixpkgs.nixlore.dev>
References: <161546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161546#issuecomment-1049336984
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2 packages failed to build:
> * libplacebo
> * wgpu-utils

libplacebo is failing due to not being able to find `libunwind`. wgpu-utils can’t find `objc.h`. Both of these are also failing on master for the same reasons.
