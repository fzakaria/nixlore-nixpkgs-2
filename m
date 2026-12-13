From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ilo: 2.0.2 -> 2.0.3
Date: Sun, 13 Dec 2026 10:02:17 +0000
Message-ID: <601766.patch.7d5a72755bac@nixpkgs.nixlore.dev>
In-Reply-To: <601766@nixpkgs.nixlore.dev>
References: <601766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601766/commits/7d5a72755bac34ec45011519897758ea3fa84e7b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/il/ilo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/il/ilo/package.nix b/pkgs/by-name/il/ilo/package.nix
index db91bc1ba328..f4bf5c64ee14 100644
--- a/pkgs/by-name/il/ilo/package.nix
+++ b/pkgs/by-name/il/ilo/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ilo";
-  version = "2.0.2";
+  version = "2.0.3";
 
   src = fetchFromGitHub {
     owner = "Fraunhofer-IIS";
     repo = "ilo";
     tag = "r${finalAttrs.version}";
-    hash = "sha256-az7fnZG8js+vGVtECcwcHu2JuvME1vJoQlKbkAwgO9w=";
+    hash = "sha256-nHf+wgcj0kmELY+6yayCdmDacvq6zfW7YnDMP0eplhM=";
   };
 
   __structuredAttrs = true;
