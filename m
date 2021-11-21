From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ncgopher: 0.2.0 -> 0.3.0
Date: Sun, 21 Nov 2021 09:55:00 +0000
Message-ID: <146857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146857
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change build fails as:

    error[E0277]: cannot divide `usize` by `u32`
        --> /build/ncgopher-0.2.0-vendor.tar.gz/lexical-core/src/atof/algorithm/math.rs:1254:17
         |
    1254 |     let div = n / bits;
         |                 ^ no implementation for `usize / u32`

The change bases on latest current git tree of `ncgopher`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/146857
base-commit: 65d55c917575e2064f389b97ff41ab8cbabf84d5
