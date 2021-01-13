From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asterisk: Bump all packages
Date: Wed, 13 Jan 2021 11:59:16 +0000
Message-ID: <104290.c759402881@nixpkgs.nixlore.dev>
In-Reply-To: <104290@nixpkgs.nixlore.dev>
References: <104290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104290#issuecomment-759402881
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backported in 875bcac79d4447ac8f3c5f041cce8520cafb79ed.

I tested the backport by building `.#asterisk .#asterisk-lts .#asterisk-stable .#asterisk_13 .#asterisk_16 .#asterisk_17`.

@dasJ could you please include [version numbers into the commit message](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes)? You could split it into several commits or do something like `asterisk: 13.37.1 -> 13.38.0, 16.14.1 -> 16.15.0, ...`. That makes maintaining backports much easier, compared to finding the right commit in a list of `asterisk: Bump all packages`.
