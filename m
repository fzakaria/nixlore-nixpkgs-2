From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] k3s: 1.20.6+k3s1 -> 1.21.0+k3s1
Date: Tue, 11 May 2021 00:58:53 +0000
Message-ID: <122514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122514
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrades k3s from 1.20.6+k3s1 to 1.21.0+k3s1.

Changelog of 1.21.0+k3s1: https://github.com/k3s-io/k3s/releases/tag/v1.21.0%2Bk3s1

This upgrade is relevant because it fixes K3s for FluxCD use:
* https://github.com/fluxcd/kustomize-controller/issues/320
* https://github.com/fluxcd/flux2/issues/1344

I have tested it on aarch64, RockPro64.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122514
base-commit: 5f86a5de278d63cf65b5637745c78cea43b3163a
