From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsndfile: 1.0.30 -> 1.0.31
Date: Wed, 04 Aug 2021 19:44:49 +0000
Message-ID: <132689.c892925746@nixpkgs.nixlore.dev>
In-Reply-To: <132689@nixpkgs.nixlore.dev>
References: <132689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132689#issuecomment-892925746
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my understanding it's on by default:

> ENABLE_SSE2 - add compiler flag to enable SSE2 if required, ON by default.
> This option is for X86 and GCC compatible compilers configurations only.
> If you compile for other SIMD set, e.g. AVX2, you may want to set ENABLE_SSE2 to OFF.
> Note: This option is not active for X64 configuration, because SSE2 is always available in this mode and all optimizations are enabled by default.

And it looks like it's appropriately verified

https://github.com/libsndfile/libsndfile/blob/d60deb5d8691997b6bb28d88e3b43f322073d146/CMakeLists.txt#L89-L99
https://github.com/libsndfile/libsndfile/blob/d60deb5d8691997b6bb28d88e3b43f322073d146/src/sfconfig.h#L127-L129
