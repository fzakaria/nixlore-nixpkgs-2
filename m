From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.09] ghc:8.10.2Binary bootstrap for 8.8 on aarch64 (NixOS#97407) #101214
Date: Wed, 04 Nov 2020 22:08:29 +0000
Message-ID: <102477.c722001328@nixpkgs.nixlore.dev>
In-Reply-To: <102477@nixpkgs.nixlore.dev>
References: <102477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102477#issuecomment-722001328
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth It still seems to be around the 2gb limit(?), but I think `*_p.a` files are for profiling with static linking, are larger than the dynamic libraries and could be removed at the same time.
