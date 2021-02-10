From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/acme: Backport account rate limit fixes and tmpfile removal
Date: Wed, 10 Feb 2021 11:06:21 +0000
Message-ID: <112145.c776631679@nixpkgs.nixlore.dev>
In-Reply-To: <112145@nixpkgs.nixlore.dev>
References: <112145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112145#issuecomment-776631679
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @m1cr0man What impact will this have on existing NixOS 20.09 users with ACME certs?

Hash functions haven't actually changed since [this PR](https://github.com/NixOS/nixpkgs/pull/107769/files#diff-0e236440724996cc4ac28adc872acb41d4c0a235e9c1eff679618ba9f45918feR107), so nothing.


> I'm hitting this error, what keeps that PR from being merged?

Just needs to be noticed by maintainers that can merge it I suppose. My PRs always take a while to get in, I'm not sure what the protocol is around bumping them.
