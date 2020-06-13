From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] [20.03] golang backports
Date: Sat, 13 Jun 2020 03:35:18 +0000
Message-ID: <90217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90217
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Can we backport the `buildGoModule` changes (without the warning) so that we can use `vendorSha256` on 20.03?~~

Updated to include `buildGoModule` `vendorSha256`.

~~The last two `go` (1.14.4 and test fix) commits are in ~~staging~~ staging-next, are they okay to backport or do they need to land in master first?~~

---
GitHub: https://github.com/NixOS/nixpkgs/pull/90217
base-commit: 7bb2e7e0f69150b659a444590f0208c42f3de6d5
