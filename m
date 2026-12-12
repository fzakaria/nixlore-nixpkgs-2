From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cc1541: modernize
Date: Sat, 12 Dec 2026 23:53:04 +0000
Message-ID: <601604.patch.e3a0257f1f4d@nixpkgs.nixlore.dev>
In-Reply-To: <601604@nixpkgs.nixlore.dev>
References: <601604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601604/commits/e3a0257f1f4dd6ee308dfb18a4ab5d6b0fc8fc73
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I157436f47b9777dd69d49dbd32647af86a6a6964
---
 pkgs/by-name/cc/cc1541/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cc/cc1541/package.nix b/pkgs/by-name/cc/cc1541/package.nix
index 43b9126f0e34..a7a4823c43fd 100644
--- a/pkgs/by-name/cc/cc1541/package.nix
+++ b/pkgs/by-name/cc/cc1541/package.nix
@@ -9,10 +9,12 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "cc1541";
   version = "4.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromBitbucket {
     owner = "ptv_claus";
     repo = "cc1541";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-+9ri3fUmxLHXxq9vNMjeNXfHula3PZpjewHO6z7pIhc=";
   };
 
