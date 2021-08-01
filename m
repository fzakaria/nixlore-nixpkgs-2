From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Refactor GHC expressions
Date: Sun, 01 Aug 2021 16:57:48 +0000
Message-ID: <123599.c890553613@nixpkgs.nixlore.dev>
In-Reply-To: <123599@nixpkgs.nixlore.dev>
References: <123599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123599#issuecomment-890553613
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, that sounds good! Initially I thought it would be quite trivial to have a `common.nix` for all GHCs, but as it turns out quite a bit of things are different for the GHC versions, so this would certainly be quite a bit of work.

I was contemplating having a common expression going forward (starting with 9.0.x?), but haven't had the time yet to look into it. Also one thing I'd like to have would be to move the GHC wrapper script into its own derivation (having felt the pain of recompiling after adding a tiny tweak to it…) like we do for `cabal2nix`.
