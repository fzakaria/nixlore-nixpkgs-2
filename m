From: "alejandrosame" <alejandrosame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: remove reference to `nix-env` from fixupPhase/separateDebugInfo
Date: Thu, 14 Sep 2023 15:01:36 +0000
Message-ID: <255130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255130
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

This task is part of the efforts to not draw beginners into `nix-env` by default.

## Proposal

Find an alternative to the use of profiles [`set debug-file-directory ~/.nix-profile/lib/debug`](https://github.com/NixOS/nixpkgs/blob/c8430909172201d1e24688aeef57d5de624e196d/doc/stdenv/stdenv.chapter.md?plain=1#L990), which encourages the use of `nix-env -i`.

The most sensible approach seems to be scoping the debugging to a development shell example.

## Useful references

- https://nixos.wiki/wiki/Debug_Symbols
- https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-symlinkJoin

## Checklist

- [ ] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [ ] checked [open documentation issues] for possible duplicates
- [ ] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255130
