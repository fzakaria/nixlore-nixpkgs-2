From: "francishamel" <francishamel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: Missing `op-vscode` VSCode extension package on Nixos search
Date: Tue, 28 Mar 2023 22:12:54 +0000
Message-ID: <223646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223646
X-GitHub-Login: francishamel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

This [Nixos search query](https://search.nixos.org/packages?channel=22.11&from=0&size=50&sort=relevance&type=packages&query=op-vscode) using the `22.11` channel clearly lists the `vscode-extensions._1Password.op-vscode` package. When [querying](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=op-vscode) using the `unstable` channel, the package is not listed anymore.

It looks like it was renamed in https://github.com/NixOS/nixpkgs/commit/ec9655c09b4b41a6952b6ac9265a06aed71c9876 so maybe this could be the root cause of the issue.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/223646
