From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: NixOS VM tests on macOS
Date: Mon, 11 Sep 2023 12:33:34 +0000
Message-ID: <254552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254552
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

https://github.com/NixOS/nixpkgs/issues/108984 added the capability running NixOS VM tests from macOS, but it seems nowhere documented. There is the [`virtualisation.host.pkgs`](https://search.nixos.org/options?show=virtualisation.host.pkgs) option, but that seems not to be related to the [VM test implementation](https://github.com/NixOS/nixpkgs/blob/d1ec027cb19fed7d725f318dea5f671349702e14/nixos/lib/testing/driver.nix#L119-L124). How does one set up NixOS VM tests on macOS so we can [advertise and teach it on nix.dev](https://github.com/NixOS/nix.dev/pull/305)?

## Proposal

Add an example and some prose to the options documentation of the test driver.

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] tried to find [open documentation pull requests] for possible solutions, but search results are garbage

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254552
