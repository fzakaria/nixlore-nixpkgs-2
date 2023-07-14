From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-07-06
Date: Fri, 14 Jul 2023 15:32:17 +0000
Message-ID: <241951.c1636030329@nixpkgs.nixlore.dev>
In-Reply-To: <241951@nixpkgs.nixlore.dev>
References: <241951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241951#issuecomment-1636030329
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Darwin seems less clear, as there's more noise, and there's probably also more genuine regressions. For example, rebuilding stdenv bootstrap tools: https://hydra.nixos.org/build/227102296#tabs-buildsteps

That `as` is a script isn’t actually a change for aarch64-darwin, so that’s surprising. I’ll take a look at it, though I’m not sure being able to build the bootstrap tools is necessarily a blocker.

There are also a couple of PRs fixing things (build2 #243440, GHC 9.6.2 #243478) that were broken by the switch to llvm-ar.
