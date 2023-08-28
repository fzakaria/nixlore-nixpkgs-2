From: "ScottFreeCode" <ScottFreeCode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: callCabal2Nix
Date: Mon, 28 Aug 2023 02:50:23 +0000
Message-ID: <251884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251884
X-GitHub-Login: ScottFreeCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Nix has a very nice `callCabal2nix` function that can wrap a Haskell project and provide the dependencies for it without having to change the Haskell project, which remains the source of truth.

When I figured this out, I couldn't actually find documentation for this anywhere. It doesn't even come up in https://haskell4nix.readthedocs.io/search.html?q=callCabal2Nix&check_keywords=yes&area=default

## Proposal

We could do with, at the very least, some minimal examples like https://gist.github.com/ScottFreeCode/9b0ea3e52fa56c93ea8ca14791e55bb4

(I'm not 100% certain the monorepo ones are correct in terms of publishing the packages. And I haven't begun to figure out things like how to control the compiler version, say if you want to avoid that one GNU library, or cross compile, or whatever.)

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

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251884
