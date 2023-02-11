From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Sat, 11 Feb 2023 21:16:02 +0000
Message-ID: <176557.c1426878190@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#issuecomment-1426878190
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu just rebased. Annoying but wasn't all that bad. Personally I can't spend a lot of time on this, but it seems that the PR is in a decent state now.

TODO: hacking
 - [ ] maybe refactor `exposeIntermediateAttrs` as mentioned in last commit: (nixos/lib/testing: Pull callTest in)
 - [ ] `extraConfig` -> `test` <= just use the term from the domain. It's a test configuration module, so call it `test`.
 - [ ] fix the rebase mistake that caused a test for a bad module system feature to be readded

TODO: review
 - [ ] thorough review of the correctness of the rebase, especially check for subtle changes in the tests
 - [ ] final review of docs

 > Maybe the same should be done for exposeIntermediateAttrs. It'd turn
> the two functions into a catamorphism that's integrated into the
> modules.

TODO: final double-check; manual testing
- [ ] `nixosTests`
- [ ] `nixosTest`
- [ ] `nixos.lib.*`
- [ ] `testing-python.nix`/`makeTest`
- [ ] `nixos/release-combined.nix`/`nixos.tests`
