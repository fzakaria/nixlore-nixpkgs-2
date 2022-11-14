From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/parse.nix: mkSkeletonFromList: improve readability
Date: Mon, 14 Nov 2022 07:30:50 +0000
Message-ID: <180964.c1313211862@nixpkgs.nixlore.dev>
In-Reply-To: <180964@nixpkgs.nixlore.dev>
References: <180964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180964#issuecomment-1313211862
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Squashed, because it wasn't worth rebasing past 25 separate commits.

I've added `*-*-freebsd*` to the `cpu-vendor-os` fork of the `*-*-*` case.

Note that freebsd can be used in the other (`cpu-kernel-environment`) fork as well; `x86_64-freebsd-gnu` [is still valid](https://www.debian.org/ports/kfreebsd-gnu/) although I don't think glibc still builds on freebsd.  But there's no need to parse it unless somebody is serious about adding that capability.
