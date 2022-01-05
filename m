From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm12: create fix-llvm-issue-49955.patch
Date: Wed, 05 Jan 2022 09:22:56 +0000
Message-ID: <152321.c1005514091@nixpkgs.nixlore.dev>
In-Reply-To: <152321@nixpkgs.nixlore.dev>
References: <152321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152321#issuecomment-1005514091
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Does this need to go to `staging-next`? In general we'd send this to `staging`

I don't remember who told me to put this against `staging-next`, I rebased against `staging`.

> * Can we `fetchpatch` the patch or did it need to be rebased?

No, we can't. It's extracted from this comment: https://github.com/llvm/llvm-project/issues/49955#issuecomment-981043032

> * LLVM 13 is unaffected?

I do not know.
