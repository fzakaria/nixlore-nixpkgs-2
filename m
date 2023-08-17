From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arm-trusted-firmware: tell Makefile how our C compilers are named
Date: Thu, 17 Aug 2023 08:00:30 +0000
Message-ID: <247922.c1681820134@nixpkgs.nixlore.dev>
In-Reply-To: <247922@nixpkgs.nixlore.dev>
References: <247922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247922#issuecomment-1681820134
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Something in Binutils 2.39 or 2.40 broke `arm-trusted-firmware`'s wake-from-sleep on RK3399. Nixpkgs aggressively deletes old binutils -- **except for vendor toolchains,** which I will probably be forced to switch to.

We could re-introduce a version in principle, although overriding the binutils version used to build something is a bit finnicky.
