From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: Improve section on how to use Quicklisp/ASDF/other library manager for `lisp-modules`
Date: Wed, 09 Aug 2023 12:05:17 +0000
Message-ID: <248132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248132
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem
 I feel like the documentation isn't helping a lot on how I can use `quickload`, `asdf:load-system` or any other alternative library/packaging solution. 

I've been trying to figure out how to use [`lisp-modules`](https://nixos.org/manual/nixpkgs/stable/#lisp) to create a [Nix package](https://github.com/Ashvith10/nixpkgs/tree/add-lem-to-nixpkgs) - the project I'm trying to nix-ify is [`lem`](https://github.com/lem-project/lem).

[This](lem-project/lem#890) issue should give an insight on what problem I'm dealing with - it's about the package `QL`. Alternatively, I've also tried replacing `quickload` with `asdf:load-system`, but then, it complains about the package `ASDF` missing.

The three packages that I'm in need of:
- `quick-patch`
- `lem-ncurses`
- `lem-sdl2`

## Proposal
\-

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


## Ping maintainers
@Uthar 
@7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248132
