From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox_decrypt: unstable-2021-12-29 -> unstable-2022-09-28
Date: Tue, 15 Mar 2022 12:53:45 +0000
Message-ID: <164263.patch.4e5bbefc7031@nixpkgs.nixlore.dev>
In-Reply-To: <164263@nixpkgs.nixlore.dev>
References: <164263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164263/commits/4e5bbefc7031648d576de0759c9a4878f67288a7
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/firefox_decrypt/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/firefox_decrypt/default.nix b/pkgs/tools/security/firefox_decrypt/default.nix
index 3ca0774e22ea..aafc5cbc419f 100644
--- a/pkgs/tools/security/firefox_decrypt/default.nix
+++ b/pkgs/tools/security/firefox_decrypt/default.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "firefox_decrypt";
-  version = "unstable-2021-12-29";
+  version = "unstable-2022-09-28";
 
   src = fetchFromGitHub {
     owner = "unode";
     repo = pname;
-    rev = "a3daadc09603a6cf8c4b7e49a59776340bc885e7";
-    sha256 = "0g219zqbdnhh9j09d9a0b81vr6j44zzk13ckl5fzkr10gqndiscc";
+    rev = "53325de4fe7f502397799d2eb25844dd1f935e3b";
+    sha256 = "sha256-bRH7PVJXMg6Xv9niOCSZRHATkB7Wbb8iLak0VtjJV7I=";
   };
 
   nativeBuildInputs = [ wrapPython ];
