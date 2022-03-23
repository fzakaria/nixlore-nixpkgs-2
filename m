From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/terminal-emulators: fix nonexistant `stdenv.lib` in maintainers
Date: Wed, 23 Mar 2022 11:22:17 +0000
Message-ID: <165435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165435
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes evaluation of tests' meta.maintainers. `stdenv.lib` was deprecated and removed in the 17 months between opening and merging #103733, and I didn't catch it when rebasing and updating it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/165435
base-commit: 7aa377336ec93fbb70150804679d222f14c5e87a
