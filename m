From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: regression: vector support for darwin, leveldb has regressed in 0.12.x
Date: Wed, 17 Mar 2021 01:22:16 +0000
Message-ID: <116574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116574
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What it says on the tin: `vector`, as of 0.12.1 in staging (c.f. #116017), does not support LevelDB for stage storage, nor does it support macOS.

This is just a tracking issue so we don't forget about either of these, since technically they're regressions over 0.10.0...

/cc @happysalada

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116574
