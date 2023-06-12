From: "PhilippWoelfel" <PhilippWoelfel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: wgautomesh
Date: Mon, 12 Jun 2023 21:51:59 +0000
Message-ID: <237433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237433
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem
Module `wgautomesh` provides an option [services.wgautomesh.gossipSecretFile](https://search.nixos.org/options?channel=23.05&show=services.wgautomesh.gossipSecretFile&from=0&size=50&sort=alpha_asc&type=packages&query=services.wgautomesh) with the description "File containing the shared secret key to use for gossip encryption. [...].". But there is no information about what the shared secret entails. For example, can it be any string or does it have to be a of a specific format?
The upstream repo does also not provide this information.

## Proposal

Give a brief sentence describing the format of the shared secret that needs to be stored in that file. E.g., "Can contain any string of arbitrary length" (assuming that's the case).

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

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237433
