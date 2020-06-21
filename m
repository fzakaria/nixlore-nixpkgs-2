From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/users-groups: do not check validity of special hashes
Date: Sun, 21 Jun 2020 15:56:50 +0000
Message-ID: <91238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91238
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixup of PR #83171

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS)
- [x] Built manual
- [x] Tested via one or more NixOS test(s): `nixosTests.mutableUsers``
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @tilpner @erictapen

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91238
base-commit: b2aa673d5ac626c429417ef4cb4ff9c866ff74f4
