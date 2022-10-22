From: "yukiisbored" <yukiisbored@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: All labels should have descriptions
Date: Sat, 22 Oct 2022 13:36:51 +0000
Message-ID: <197227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197227
X-GitHub-Login: yukiisbored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Currently the nixpkgs repository has 167 labels and most of them lack a description of what each of them mean. This is especially confusing with labels such as [`8.has: package (new)`](https://github.com/NixOS/nixpkgs/labels/8.has:%20package%20(new)), [`8.has: package (update)`](https://github.com/NixOS/nixpkgs/labels/8.has:%20package%20(update)) which aren't clear, even if you look at the list of issues.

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

Every single label must have a clear and concise description on what they mean and what kind of issues / pull requests should have them.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197227
