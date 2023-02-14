From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: Merge NixOS Wiki article on NixOS modules into the manual
Date: Tue, 14 Feb 2023 10:41:18 +0000
Message-ID: <216295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216295
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Currently there are two prominent pieces of documentation on NixOS modules. This is confusing for beginners in two ways:
1. It misleads them into thinking the NixOS Wiki is the authoritative and curated source of documentation, which it is not.
2. It requires them switching back and forth between different resources, which have high overlap but are both incomplete ("tab explosion").

Related:
- https://discourse.nixos.org/t/usability-study-session-4/21422
- https://discourse.nixos.org/t/usability-study-session-10/21456
- https://discourse.nixos.org/t/usability-study-session-5/21424

## Proposal

Merge into [NixOS Wiki: NixOS Modules](https://nixos.wiki/wiki/NixOS_modules) into [NixOS manual: Writing NixOS modules](https://nixos.org/manual/nixos/unstable/index.html#sec-writing-modules) and link from the Wiki article to the manual.

This can be done in multiple steps, but in any case will be quite some work untangling the overlap and the differences.

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [ ] checked [open documentation pull requests] for possible solutions

Note: Did not check the [entire list of possible PRs](https://github.com/NixOS/nixpkgs/pulls?&q=is%3Aopen+is%3Apr+label%3A"8.has%3A+documentation"+label%3A"6.topic%3A+nixos"+module).

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216295
