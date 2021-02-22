From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: fix tests
Date: Mon, 22 Feb 2021 20:48:46 +0000
Message-ID: <113849.c783665155@nixpkgs.nixlore.dev>
In-Reply-To: <113849@nixpkgs.nixlore.dev>
References: <113849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113849#issuecomment-783665155
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll also note that the current patch from upstream doesn't work against vector 0.10; it was applied against some actual indeterminate unreleased state after `0.10` was released, changing the source code enough for the patch to fail.

I'm looking into this, it might be easy to fix.
