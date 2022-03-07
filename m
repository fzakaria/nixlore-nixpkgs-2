From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: backport 9p-darwin to v6.2.0
Date: Mon, 07 Mar 2022 21:05:21 +0000
Message-ID: <162243.c1061135309@nixpkgs.nixlore.dev>
In-Reply-To: <162243@nixpkgs.nixlore.dev>
References: <162243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162243#issuecomment-1061135309
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais 

Just force-pushed some changes. 

- Each of the commits is broken out now (for easier picking-and-choosing, as well as a cleaner potential switchover to the per-commit URL fetchpatch style of gitlab whenever the PR gets merged.)
- All the changes which don't apply cleanly have been broken out into patch files.
- Because the second commit (which also stopped applying cleanly) is now a patch file, the `sed` changes are no longer needed before building.

This can either be merged as is (and then I can prepare a smaller subsequent PR to point the nine patches to QEMU upstream), or we can wait till whenever it gets merged and I'll force push one more time. I'm not sure on timeline for when that merge would happen. The 9p maintainer submitted this latest pull request incorporating these changes this morning.
