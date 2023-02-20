From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudatoolkit: prune broken symlinks in `postFixup`
Date: Mon, 20 Feb 2023 18:44:11 +0000
Message-ID: <217322.c1437422247@nixpkgs.nixlore.dev>
In-Reply-To: <217322@nixpkgs.nixlore.dev>
References: <217322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217322#issuecomment-1437422247
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Approved - isn't this change for xgboost already included in #217333?

I couldn't figure out a way to test with `nixpkgs-review` besides rebasing on top of the branches containing the changes I needed. Specifying multiple PRs to test seemed to test them sequentially, so I'm stacking them.

If there's a better way to handle PRs which depend on each other, please let me know. My current plan is to continue to rebase this as the PRs it depends on are merged into master.
