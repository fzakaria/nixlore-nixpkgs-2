From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts: test for haskell configuration overlays
Date: Thu, 09 Dec 2021 22:20:11 +0000
Message-ID: <149637.c990343653@nixpkgs.nixlore.dev>
In-Reply-To: <149637@nixpkgs.nixlore.dev>
References: <149637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149637#issuecomment-990343653
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That’s pretty cool. But it’s mostly only useful after hydra has built the current package set, right? Otherwise this sounds like a lot of builds?

Yes probably. The default mode yields 700-800 derivations at the moment. For e. g. GHC 9.2.1 it is much less (about 100) which is kind of feasible to build.

The main idea anyways is to look for regressions and potentials for cleanups, so it's okay to wait for Hydra (results are probably also kinda useful if executed on master).
