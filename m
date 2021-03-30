From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/network: allow configuring tempaddr for undeclared interfaces
Date: Tue, 30 Mar 2021 09:52:01 +0000
Message-ID: <118037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118037
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Allow disabling Privacy Extensions for interfaces without specifying them explicitly.

Previously: https://github.com/NixOS/nixpkgs/pull/62835

###### Things done

- [x] Extended `nixos/tests/ipv6.nix` to test this functionality
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118037
base-commit: 39a51c9923e0fed2a454dc2702c5c888aefb069f
