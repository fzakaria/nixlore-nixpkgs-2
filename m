From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes.addons.dns: make corefile configurable
Date: Wed, 28 Jul 2021 23:13:10 +0000
Message-ID: <128886.c888679752@nixpkgs.nixlore.dev>
In-Reply-To: <128886@nixpkgs.nixlore.dev>
References: <128886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128886#issuecomment-888679752
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Third time's the charm, I guess.  The last rerun succeeded: https://github.com/NixOS/nixpkgs/pull/128886/checks?check_run_id=3186885692

That long command in my previous comment is the way to rerun the kubernetes tests, until we reorganize them a bit.  The only annoying bit is that it's so long that the github UI no longer shows the platform on this page, so it's hard to tell if you're looking at a failed x86_64 run, or a skipped aarch64 run.

Anyway, I think this feature's good to merge now, and the next step is to fix the tests.
