From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: How to use `pkgs.yarn2nix-moretea.linkNodeModulesHook`
Date: Mon, 20 Feb 2023 00:17:31 +0000
Message-ID: <217252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217252
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

I can't find any usage documentation or examples other than [this comment](https://github.com/NixOS/nixpkgs/blob/1c60c2a81301a3b4d07ebfc3cbf7dcee7344d67c/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix#L159-L160):

> This can be used as a shellHook in mkYarnPackage. It brings the built node_modules into the shell-hook environment.

How is it meant to be used in [`mkYarnWorkspace`](https://github.com/NixOS/nixpkgs/blob/1c60c2a81301a3b4d07ebfc3cbf7dcee7344d67c/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix#L170)?

Basically, how do you set up a Nix shell with Yarn module executables on `$PATH`?

## Proposal

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

Ping @zimbatm as [the original developer](https://github.com/nix-community/yarn2nix/pull/35) and @frontsideair because of [this comment](https://github.com/nix-community/yarn2nix/pull/35#issuecomment-319013825).

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217252
