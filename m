From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus-lts: 7.0.2-unstable-2026-11-27 -> 7.0.2
Date: Sun, 13 Dec 2026 02:38:07 +0000
Message-ID: <601642.patch.d1038caf474d@nixpkgs.nixlore.dev>
In-Reply-To: <601642@nixpkgs.nixlore.dev>
References: <601642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601642/commits/d1038caf474d88679f68a4b336fae23a1052ede6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/incus/lts.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/in/incus/lts.nix b/pkgs/by-name/in/incus/lts.nix
index 866768ab0b5a..34c6a7d9220b 100644
--- a/pkgs/by-name/in/incus/lts.nix
+++ b/pkgs/by-name/in/incus/lts.nix
@@ -1,8 +1,8 @@
 import ./generic.nix {
-  hash = "sha256-sq2Ed07yPlOuO7l29v7T6zb1ZVeBfbA6z14+jxQ7K4E=";
-  version = "7.0.2-unstable-2026-11-27";
-  vendorHash = "sha256-n4b6XAmkrO4Mgd05cr1apcRCC1eKeRsZTX0AKvWcX8Q=";
-  rev = "11c8e7c9620c1e282d87e0e26ea04a20dd06fa46";
+  hash = "sha256-LYQ7PFYLjXGqztovhvfJ9XR7xpinPvMvKZgiqsAUvbc=";
+  version = "7.0.2";
+  vendorHash = "sha256-huplVEZrpV5jI2nXJcmtFeY5SPDBSYwoZ1EtvEUY5Q0=";
+  rev = "v7.0.2";
   lts = true;
   nixUpdateExtraArgs = [
     "--version-regex=^v(7\\.0\\.[0-9]+)$"
