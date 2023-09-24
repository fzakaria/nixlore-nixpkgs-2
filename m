From: "abhillman" <abhillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: Consider Adding `metadata.keywords`
Date: Sun, 24 Sep 2023 06:50:47 +0000
Message-ID: <257032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257032
X-GitHub-Login: abhillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

`NixOS Options` on search.nixos.org is a fantastic feature. That said, search results can be constrained on account of a given search being missing from a given _option_ description.

Here is a concrete example of a change request where this feature would enhance searchability for options while reducing maintainability burdens https://github.com/NixOS/nixpkgs/pull/257029.

## Proposal

There are two options I can think of that would help with this problem:

We propose that the meta section for a given package contains a _keywords_ section

## Counter-argument

This section does not normally exist the GitHub `nixpkgs` issues template, but I add it for completeness. One of the _disadvantages_ of a `keywords` section is that it could potentially lead to extraneous search results. That said, I can not readily think of a concrete example (i.e. search query/keyword) that would exhibit this potential problem.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/257032
