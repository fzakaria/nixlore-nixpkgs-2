From: "Felix Andreas" <felix.andreas95@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] Use libcyaml and libaudec from nixpkgs
Date: Tue, 06 Jul 2021 16:02:11 +0000
Message-ID: <129457.patch.1dec7381085b@nixpkgs.nixlore.dev>
In-Reply-To: <129457@nixpkgs.nixlore.dev>
References: <129457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129457/commits/1dec7381085beb149d5099f7029a515fc5f85e35
X-GitHub-Login: felix-andreas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/zrythm/default.nix    |     6 +-
 pkgs/development/libraries/audec/default.nix  |    27 -
 .../libraries/libcyaml/default.nix            |    27 -
 pkgs/top-level/all-packages.nix               | 18522 ++++++++--------
 4 files changed, 9544 insertions(+), 9038 deletions(-)
 delete mode 100644 pkgs/development/libraries/audec/default.nix
 delete mode 100644 pkgs/development/libraries/libcyaml/default.nix

[nixlore: this patch is 1340254 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
diff --git a/pkgs/development/libraries/audec/default.nix b/pkgs/development/libraries/audec/default.nix
diff --git a/pkgs/development/libraries/libcyaml/default.nix b/pkgs/development/libraries/libcyaml/default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/1dec7381085beb149d5099f7029a515fc5f85e35.patch
