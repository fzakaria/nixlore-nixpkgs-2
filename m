From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] graphene: 1.10.6 -> 1.10.8
Date: Sun, 10 Apr 2022 02:49:32 +0000
Message-ID: <168087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168087
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://github.com/ebassi/graphene/releases/tag/1.10.8
https://github.com/ebassi/graphene/compare/1.10.6...1.10.8

I updated the patch because of https://github.com/ebassi/graphene/commit/2a16dfafb3653ef47a1cce3eb1153aa711f316ac

###### Things done

- On x86_64-linux:
  - [x] Built `graphene.passthru.tests` `gnome.mutter.passthru.tests` on 83178f1b6ef26c825f43f7c5d95e253fd1f89cf3.
  - [x] Built `pkgsCross.aarch64-multiplatform.graphene` on 3d00b96148da49d08641488ad9f6d67d904b86dc.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/168087
base-commit: 1ddb0fe08cac0605f04c30929d82b2302d4ccbbd
