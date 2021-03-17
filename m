From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ktlint: 0.40.0 -> 0.41.0
Date: Wed, 17 Mar 2021 14:02:48 +0000
Message-ID: <116627.patch.2307e48b98eb@nixpkgs.nixlore.dev>
In-Reply-To: <116627@nixpkgs.nixlore.dev>
References: <116627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116627/commits/2307e48b98eb537e690e0dcabe1306df900f3c62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ktlint/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ktlint/default.nix b/pkgs/development/tools/ktlint/default.nix
index 4abe6b6d17fa..9b09dd26b23b 100644
--- a/pkgs/development/tools/ktlint/default.nix
+++ b/pkgs/development/tools/ktlint/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "ktlint";
-  version = "0.40.0";
+  version = "0.41.0";
 
   src = fetchurl {
     url = "https://github.com/shyiko/ktlint/releases/download/${version}/ktlint";
-    sha256 = "17n1xdalz38h9p4ylcpkbbqp22b1np5l8y5l3r58kaf9k8p6cfa7";
+    sha256 = "sha256-Q4vQmOXorMlmlASAsCWvcCC9qmZpjH12BCQWMUEA4YM=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
