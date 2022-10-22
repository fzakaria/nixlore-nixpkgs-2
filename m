From: "moul" <moul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to conditionally install packages for macOS >= 12?
Date: Sat, 22 Oct 2022 15:14:37 +0000
Message-ID: <197237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197237
X-GitHub-Login: moul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

I can't find a way to make conditions based on darwin versions.

I was looking for an helper like `stdenv.isDarwin` but for the version.

My goal is to install or not a package if macOs version is >= 12 (Monterey).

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

Add the helper if missing?

Add an example in configuration.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197237
