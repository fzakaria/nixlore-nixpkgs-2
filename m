From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Agda: Fix haskell version 2.6.1
Date: Thu, 11 Jun 2020 14:37:35 +0000
Message-ID: <90143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90143
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the future, it would be good to maintain multiple `agdaPackages` sets along side different versions, like how `coq-packages` is set up. To do this we would need access to different versions of Agda. As a start I have tried to fix version `2.6.1` of `Agda` so that the current package set can be fixed to this version and won't break when another version comes out.

My understanding is that this will make an `Agda` package which follows the latest version, and an `Agda_2_6_1` package which is fixed on `2.6.1`. Apologies if what I have done in this PR does not do this or if there is a better way to achieve this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/90143
base-commit: 2d3f0fef7a13333ee76e3467aa80f64254274009
