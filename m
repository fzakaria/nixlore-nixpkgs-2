From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hexstring: unbreak
Date: Mon, 10 Jul 2023 05:01:36 +0000
Message-ID: <242528.c1628189652@nixpkgs.nixlore.dev>
In-Reply-To: <242528@nixpkgs.nixlore.dev>
References: <242528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242528#issuecomment-1628189652
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your review :)

>     * Could you target the `haskell-updates` branch instead of `master`?  Make sure to read https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md before rebasing.

Done!

>     * We generally try not to carry around patches in Nixpkgs.  Is there some way you can fetch this change from upstream, ideally with `fetchpatch`?  You should be able to find a bunch of uses of `fetchpatch` in `configuration-common.nix`.

The patch is taken from here: https://github.com/solatis/haskell-hexstring/issues/3 
Upstream is irresponsive and there is no PR open. I also had to adapt it a little bit for it to apply cleanly. So I don't think we can do anything else that carry it in nixpkgs, tell me if you have another idea.


>     * Make sure not to commit any formatting changing (like in `configuration-common.nix`) since it makes the diff too hard to read.

Oopsie, fixed.
