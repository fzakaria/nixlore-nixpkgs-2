From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] buildGoModule: update deleteVendor docs
Date: Wed, 12 Aug 2020 09:49:33 +0000
Message-ID: <95246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95246
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen some confusion about when `deleteVendor` should be used, we don't explain that is is for when the vendor folder is broken or incomplete and that `vendorSha256 = null` is preferred.

Simplifying the message and listing the less common options in the docs should be fine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95246
base-commit: 74ea2b2123672e43a41d3142070ac50eab46b60f
