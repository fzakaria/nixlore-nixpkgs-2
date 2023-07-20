From: "sullyj3" <sullyj3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: `nixos-rebuild` manpages not included on non-nixos
Date: Thu, 20 Jul 2023 06:57:32 +0000
Message-ID: <244450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244450
X-GitHub-Login: sullyj3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

I'm using `nixos-rebuild` on non-nixos with the `--target-host` flag as a deployment tool. I have it in a devShell, like so:
```nix
devShells.default = pkgs.mkShell {
  buildInputs = [
    pkgs.nixos-rebuild
  ];
};
```
However, both `man nixos-rebuild` and `nixos-rebuild --help`, give
```
No manual entry for nixos-rebuild
```
## Proposal

I propose that the relevant manpage be included in the package.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/244450
