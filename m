From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm12: create fix-llvm-issue-49955.patch
Date: Wed, 05 Jan 2022 09:05:20 +0000
Message-ID: <152321.c1005501644@nixpkgs.nixlore.dev>
In-Reply-To: <152321@nixpkgs.nixlore.dev>
References: <152321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152321#issuecomment-1005501644
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Fixed `staging-next` eval in fba4cce694d, you can rebase to fix CI
* Does this need to go to `staging-next`? In general we'd send this to `staging`
* Can we `fetchpatch` the patch or did it need to be rebased?
* LLVM 13 is unaffected?
