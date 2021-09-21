From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfabric: meta.platforms = lib.platforms.all and 1.13.0 -> 1.13.1
Date: Tue, 21 Sep 2021 19:28:45 +0000
Message-ID: <138780.r760168901@nixpkgs.nixlore.dev>
In-Reply-To: <138780@nixpkgs.nixlore.dev>
References: <138780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138780#pullrequestreview-760168901
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with OpenMPI and osu-micro-benchmarks on 2 nodes with Omnipath 100 intel interface
(with `--mca pml ^ucx` to force the use of psm2). Seems to work, but got errors with PMXI. I'm going to test an upgrade of libpmxi.

Reviewed-by: bzizou <bzizou@users.noreply.github.com>
