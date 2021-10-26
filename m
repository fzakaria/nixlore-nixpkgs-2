From: "Jeremy Kolb" <kjeremy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] uniscribe: Add myself as maintainer
Date: Tue, 26 Oct 2021 12:37:40 +0000
Message-ID: <142990.patch.932e66a53f70@nixpkgs.nixlore.dev>
In-Reply-To: <142990@nixpkgs.nixlore.dev>
References: <142990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142990/commits/932e66a53f702c11f335fe5e7e126bb97a55b639
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/uniscribe/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/text/uniscribe/default.nix b/pkgs/tools/text/uniscribe/default.nix
index 326e9498fb94..169d6c250795 100644
--- a/pkgs/tools/text/uniscribe/default.nix
+++ b/pkgs/tools/text/uniscribe/default.nix
@@ -21,10 +21,10 @@ stdenv.mkDerivation rec {
 
   passthru.updateScript = bundlerUpdateScript "uniscribe";
 
-  meta = {
+  meta = with lib; {
     description = "Explains  Unicode characters/code points: Displays their name, category, and shows compositions";
     homepage = "https://github.com/janlelis/uniscribe";
-    license = lib.licenses.mit;
-    maintainers = [];
+    license = licenses.mit;
+    maintainers = with maintainers; [ kjeremy ];
   };
 }
