From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ambiguous choice of setup hooks document location
Date: Thu, 13 Oct 2022 03:17:58 +0000
Message-ID: <195759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195759
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

After #168932, there are two places to document the setup hooks:
1.  [6.7. Package setup hooks (ssec-setup-hooks)](https://nixos.org/manual/nixpkgs/unstable/#ssec-setup-hooks)
2.  [Chapter 16. Hooks reference (chap-hooks)](https://nixos.org/manual/nixpkgs/unstable/#chap-hooks)

How should contributors choose between them?

## Checklist

- [X] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [X] checked [open documentation issues] for possible duplicates
- [X] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

## Proposal

1.  Document the roles of each part of hook documentation.
2.  Merge one of them into another, so that there's only one place to document setup hooks.

## Maintainers

@edolstra (01da550)
@Ericson2314 (#26805)
@roberth (#168932)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195759
