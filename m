From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document Import From Derivation
Date: Mon, 10 Oct 2022 10:10:25 +0000
Message-ID: <195350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195350
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Currently the "Import From Derivation" (IFD) pattern is only documented in the NixOS Wiki, and therefore not curated by Nixpkgs maintainers. Even the [manual refers to the Wiki](https://nixos.org/manual/nixpkgs/unstable/#javascript-outside-nixpkgs).

This means, there is no authoritative reference on the concept.

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

## Proposal

Document IFD and Nixpkgs' policy in the Nixpkgs manual in full detail.

Related:
- [Nix manual: `allow-import-from-derivation`](https://nixos.org/manual/nix/unstable/command-ref/conf-file.html#conf-allow-import-from-derivation)
- [NixOS Wiki: Import From Derivation](https://nixos.wiki/wiki/Import_From_Derivation)

Related discussions involving IFD:
- https://github.com/NixOS/nixpkgs/pull/188354#discussion_r957656189
- https://github.com/NixOS/nixpkgs/pull/112083

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195350
