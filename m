From: "Sam Bossley" <bossley.samuel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add bossley9
Date: Fri, 07 Jul 2023 23:17:41 +0000
Message-ID: <242151.patch.883c0683daed@nixpkgs.nixlore.dev>
In-Reply-To: <242151@nixpkgs.nixlore.dev>
References: <242151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242151/commits/883c0683daedbdee855c8b1524a86b8bd1156df1
X-GitHub-Login: bossley9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     | 6 ++++++
 pkgs/tools/wayland/wlay/default.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b8ad4e9724cb..cfd2a4ee4dbc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2307,6 +2307,12 @@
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
