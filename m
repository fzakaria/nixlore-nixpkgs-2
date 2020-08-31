From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/27] buildGoPackage: check/delete vendor
Date: Mon, 31 Aug 2020 06:21:35 +0000
Message-ID: <96735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96735
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen several existing and newly submitted packages using an unnecessary `goDeps` with `buildGoPackage`, hopefully this would point people in the right direction.

Copied `deleteVendor` from `buildGoModule` to cover cases when we don't want to use the vendor folder.

~~Would need to rebuild/fix packages and update docs before merging.~~ Done.

cc @NixOS/golang

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96735
base-commit: f12217c366cedaf69ec7b1cb51c0be10c16f4dcd
