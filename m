From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Merge nixos-hardware into nixpkgs under `/nixos/hardware`
Date: Sat, 20 Jun 2020 11:10:36 +0000
Message-ID: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merges https://github.com/NixOS/nixos-hardware into nixpkgs.

This will give better discoverability, and considering the low
turnover (less than 100 commits in the last year and only 350 total)
it won’t make any dent on the size of nixpkgs.

We have a monorepo, let’s use it.

cc @Mic92 and @yegortimoshenko as the top contributors to nixos-hardware.

Followup:
- [ ] Move the few issues on nixos-hardware to the nixpkgs issue tracker
- [ ] Archive nixos-hardware
- [ ] Move the stray hardware definitions in `nixos/modules/installer/cd-dvd` (e.g. the raspberripy definitions) to `nixos/hardware`
- [ ] Think about how to integrate the tests
- [ ] Integrate into nixos-generate-config
- [ ] Mention in nixos installer configuration.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91160
base-commit: 3eea039a964ecefbc657498b3829dfa19727f069
