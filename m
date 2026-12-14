From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qca-swiss-army-knife: 0-unstable-2026-11-26 -> 20130108-unstable-2026-12-13
Date: Mon, 14 Dec 2026 00:42:34 +0000
Message-ID: <602138.patch.433ae02e764e@nixpkgs.nixlore.dev>
In-Reply-To: <602138@nixpkgs.nixlore.dev>
References: <602138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602138/commits/433ae02e764ed46ec99374dc097537d732c392a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214004234.4zg7TYuCeg_giZZJXwuS6xMujmuuydrTEieoItoHcTU@z>

---
 pkgs/by-name/qc/qca-swiss-army-knife/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qc/qca-swiss-army-knife/package.nix b/pkgs/by-name/qc/qca-swiss-army-knife/package.nix
index 2d60acb4e919..d3dc2c6a5d2f 100644
--- a/pkgs/by-name/qc/qca-swiss-army-knife/package.nix
+++ b/pkgs/by-name/qc/qca-swiss-army-knife/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qca-swiss-army-knife";
-  version = "0-unstable-2026-11-26";
+  version = "20130108-unstable-2026-12-13";
 
   src = fetchFromGitHub {
     owner = "qualcomm";
     repo = "qca-swiss-army-knife";
-    rev = "52c32927aeef054b9aec78501c2386868c2956a3";
-    hash = "sha256-07oFyiUgwxihB3G5E9Ixx/tNNne1CHUlZgoJ/obEYUs=";
+    rev = "c98e7cace89e1968faad3d4e87181ab0d6ef0446";
+    hash = "sha256-uay5TNN9nqMa+0IdsrXpQ9jk8HFJJqmgihQm4D5Zy5g=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/tools/edump";
