From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-fonts: split into 1618 packages
Date: Wed, 08 Feb 2023 16:30:36 +0000
Message-ID: <215335.patch.600e7d308020@nixpkgs.nixlore.dev>
In-Reply-To: <215335@nixpkgs.nixlore.dev>
References: <215335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215335/commits/600e7d30802005adcb21881aa944ba449fe249d8
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/google-fonts/default.nix |  106 +-
 pkgs/data/fonts/google-fonts/readme.md   |  101 +
 pkgs/data/fonts/google-fonts/srcs.nix    | 6690 ++++++++++++++++++++++
 pkgs/data/fonts/google-fonts/update.sh   |  171 +
 pkgs/data/fonts/ricty/default.nix        |    4 +-
 5 files changed, 7005 insertions(+), 67 deletions(-)
 create mode 100644 pkgs/data/fonts/google-fonts/readme.md
 create mode 100644 pkgs/data/fonts/google-fonts/srcs.nix
 create mode 100755 pkgs/data/fonts/google-fonts/update.sh

[nixlore: this patch is 415141 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/data/fonts/google-fonts/default.nix b/pkgs/data/fonts/google-fonts/default.nix
diff --git a/pkgs/data/fonts/google-fonts/readme.md b/pkgs/data/fonts/google-fonts/readme.md
diff --git a/pkgs/data/fonts/google-fonts/srcs.nix b/pkgs/data/fonts/google-fonts/srcs.nix
diff --git a/pkgs/data/fonts/google-fonts/update.sh b/pkgs/data/fonts/google-fonts/update.sh
diff --git a/pkgs/data/fonts/ricty/default.nix b/pkgs/data/fonts/ricty/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/600e7d30802005adcb21881aa944ba449fe249d8.patch
