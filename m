From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_13, llvmPackages_git: libcxxabi: fix musl build
Date: Sun, 10 Oct 2021 18:05:21 +0000
Message-ID: <137259.r775696584@nixpkgs.nixlore.dev>
In-Reply-To: <137259@nixpkgs.nixlore.dev>
References: <137259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137259#pullrequestreview-775696584
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm. libcxxabi is failing before this commit and succeeding after.

jsyk, using pkgsMusl instead of pkgsCross.musl64 will cost fewer rebuilds because some of pkgsMusl is cached. It's also more reliable because unit tests are enabled (since it builds natively)

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
