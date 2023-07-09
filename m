From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hexstring: unbreak
Date: Sun, 09 Jul 2023 23:09:23 +0000
Message-ID: <242528.r1520987935@nixpkgs.nixlore.dev>
In-Reply-To: <242528@nixpkgs.nixlore.dev>
References: <242528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242528#pullrequestreview-1520987935
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for putting this PR together!

A couple things:

- Could you target the `haskell-updates` branch instead of `master`?  Make sure to read https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md before rebasing.
- We generally try not to carry around patches in Nixpkgs.  Is there some way you can fetch this change from upstream, ideally with `fetchpatch`?  You should be able to find a bunch of uses of `fetchpatch` in `configuration-common.nix`.
- Make sure not to commit any formatting changing (like in `configuration-common.nix`) since it makes the diff too hard to read.
