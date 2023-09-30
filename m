From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: reenable pytest-xdist
Date: Sat, 30 Sep 2023 00:27:54 +0000
Message-ID: <258122.r1651590596@nixpkgs.nixlore.dev>
In-Reply-To: <258122@nixpkgs.nixlore.dev>
References: <258122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258122#pullrequestreview-1651590596
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for putting this together @mweinelt ! Fixing the test suite on AMD CPUs is a slam dunk for me, but I have some concerns related to the peak memory usage of pytest-xdist.
