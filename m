From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mujs: 1.2.0 -> 1.3.2
Date: Wed, 30 Nov 2022 19:01:54 +0000
Message-ID: <203664.r1199870369@nixpkgs.nixlore.dev>
In-Reply-To: <203664@nixpkgs.nixlore.dev>
References: <203664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203664#pullrequestreview-1199870369
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the nixpkgs-review result on x86_64-linux, even minitube works now. ./result/bin/mujs works.

Maybe reverting commit [d592c785c0b2f9fea982ac3fe7b88fdd7c4817fc](https://git.ghostscript.com/?p=mujs.git;a=commitdiff;h=d592c785c0b2f9fea982ac3fe7b88fdd7c4817fc) makes the darwin builders happy?
