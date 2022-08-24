From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: support page size up to 64KB on AArch64
Date: Wed, 24 Aug 2022 01:52:01 +0000
Message-ID: <187824.r1083028154@nixpkgs.nixlore.dev>
In-Reply-To: <187824@nixpkgs.nixlore.dev>
References: <187824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187824#pullrequestreview-1083028154
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I was able to build this PR on my system in 4K mode then run it in 16K mode without crashes. I was also able to build and run in 16K mode.

Sadly the jemalloc shared object is still not reproducible when switching between 4K and 16K mode but that is something to fight another day. Let's merge this now so things don't crash.

Reviewed-by: tpwrules <tpwrules@users.noreply.github.com>
