From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gitkraken: 7.2.0 -> 7.3.0
Date: Sat, 05 Sep 2020 19:55:48 +0000
Message-ID: <97257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97257
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
GitKraken version [7.3.0](https://support.gitkraken.com/release-notes/current/#version-730) has been released.

___

GitKraken now depends on `libdrm` and `libgbm`

- Add `libdrm` to `libPath`
- Add `mesa` (`libgbm`) to `libPath`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97257
base-commit: b4c262f044063e057cbca45d09d3b8f244b0c960
