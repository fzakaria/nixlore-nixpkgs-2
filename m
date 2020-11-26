From: "ztzg" <ztzg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zookeeper: 3.4.12 -> 3.6.2 & assorted changes
Date: Thu, 26 Nov 2020 10:03:24 +0000
Message-ID: <104889.c734201289@nixpkgs.nixlore.dev>
In-Reply-To: <104889@nixpkgs.nixlore.dev>
References: <104889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104889#issuecomment-734201289
X-GitHub-Login: ztzg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @SuperSandro2000,

Thank you for the review.

> 2 packages failed to build:
[…]
> Warning (mostly harmless): No library found for -lzookeeper_mt

Hmm…  I'm guessing I downed a Chesterton fence too many when I removed the `-L...` from `NIX_CFLAGS_LINK`.  I have now re-added it, but have Darwin machine at hand, and thus no way to reproduce/test.
