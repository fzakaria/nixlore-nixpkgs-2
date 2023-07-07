From: "Sam Bossley" <bossley.samuel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add bossley9
Date: Fri, 07 Jul 2023 01:35:15 +0000
Message-ID: <241995.patch.a30cecc6bab9@nixpkgs.nixlore.dev>
In-Reply-To: <241995@nixpkgs.nixlore.dev>
References: <241995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241995/commits/a30cecc6bab94e2ebc4ea0c1c775d641bcf98f83
X-GitHub-Login: bossley9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     | 6 ++++++
 pkgs/tools/wayland/wlay/default.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 65dfe19ecc43..4aa869cbe475 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2301,6 +2301,12 @@
     githubId = 114830266;
     name = "Børlaag";
   };
+  bossley9 = {
+    email = "bossley.samuel@gmail.com";
+    github = "bossley9";
+    githubId = 35381535;
+    name = "Sam Bossley";
+  };
   bosu = {
     email = "boriss@gmail.com";
     github = "bosu";
diff --git a/pkgs/tools/wayland/wlay/default.nix b/pkgs/tools/wayland/wlay/default.nix
index 50237d6dc3d0..e4fb339a0ff5 100644
--- a/pkgs/tools/wayland/wlay/default.nix
+++ b/pkgs/tools/wayland/wlay/default.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/atx/wlay";
     description = "Graphical output management for Wayland";
     license = licenses.mit;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ bossley9 ];
     platforms = platforms.linux;
   };
 }
