From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Test whether all agda packages build on CI
Date: Fri, 18 Sep 2020 10:19:36 +0000
Message-ID: <98209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98209
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/98199 I nearly broke agda packages that depend on the agda standard library. It would be nice if there was some automatised check that builds all agda packages. Currently it's not very many packages, so I don't expect this to be a heavy load addition to CI.

I added such a functionality in this commit: https://github.com/NixOS/nixpkgs/pull/98199/commits/e1e2d431fb9fb2e58f9339200a58d5ba54c99e1e But it was out of scope for that PR, and also not a approach in general because that test doesn't concern the agda package set, but agda itself.

In this issue, we should determine and implement whether and how we test whether all agda packages build.

My proposal is adding a small test that builds all agda packages that are not marked as broken.

@alexarice

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98209
