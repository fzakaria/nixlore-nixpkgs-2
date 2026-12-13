From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qownnotes-tui: 1.3.4 -> 1.4.0
Date: Sun, 13 Dec 2026 02:57:04 +0000
Message-ID: <601649.patch.8c0c37636742@nixpkgs.nixlore.dev>
In-Reply-To: <601649@nixpkgs.nixlore.dev>
References: <601649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601649/commits/8c0c37636742a5ac72af463541c1ee0eba85ba1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qo/qownnotes-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qo/qownnotes-tui/package.nix b/pkgs/by-name/qo/qownnotes-tui/package.nix
index d2061eef773e..6293be80b61b 100644
--- a/pkgs/by-name/qo/qownnotes-tui/package.nix
+++ b/pkgs/by-name/qo/qownnotes-tui/package.nix
@@ -12,7 +12,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "qownnotes-tui";
-  version = "1.3.4";
+  version = "1.4.0";
 
   __structuredAttrs = true;
 
@@ -20,10 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "qownnotes";
     repo = "qownnotes-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-87qIvN/LqAfwRAt12FFKgm7PjlGnO7tYX0YdN2yMPrs=";
+    hash = "sha256-K+f/Inezqo9I5OHp84FyhbLTAjEnxZ00M6spX/pk3Rk=";
   };
 
-  cargoHash = "sha256-MxZTHeE/1uAnf1Luzzyy1YQk85dVWjjdHPgdieMjv2s=";
+  cargoHash = "sha256-mtRzOt4az2HY+jPcK7j+nqGuDefDVkzB8GdKZdgIups=";
 
   nativeBuildInputs = [
     installShellFiles
