From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_git.compiler-rt: fix build
Date: Thu, 23 Feb 2023 14:58:53 +0000
Message-ID: <217844.r1311492916@nixpkgs.nixlore.dev>
In-Reply-To: <217844@nixpkgs.nixlore.dev>
References: <217844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217844#pullrequestreview-1311492916
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've been meaning to redo `llvmPackages_git` starting from `llvmPackages_15` once some of the remaining `llvmPackages_15` PRs go through (`llvmPackages_git` is missing a fair number of patches at this point I think) but merging this fix in the interim certainly doesn't hurt!

----

I'm a little unsure whether it makes sense to share the armv7l `compiler-rt` patch between `llvmPackages_15` and `_git` (it _seems_ like the two files it touches see a fair bit of churn and I imagine `_git` will end up needing it's own version of the patch again once we update it) but this doesn't hurt either; at worst 15's version of the patch just ends up living in `common`.

Reviewed-by: rrbutani <rrbutani@users.noreply.github.com>
