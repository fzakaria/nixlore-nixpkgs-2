From: "laura" <118690640+LAURAilway@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] harsh: init at 0.8.28
Date: Sat, 26 Aug 2023 06:09:12 +0000
Message-ID: <251521.patch.b4f10786b6a8@nixpkgs.nixlore.dev>
In-Reply-To: <251521@nixpkgs.nixlore.dev>
References: <251521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251521/commits/b4f10786b6a8aa50cb778944cd6cf72e5008237b
X-GitHub-Login: LAURAilway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          | 6 ++++++
 pkgs/applications/misc/harsh/default.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 15cd47f6cc02d..1b257f7ca8382 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9489,6 +9489,12 @@
     githubId = 621759;
     name = "Lassulus";
   };
+  laurailway = {
+    email = "laurailway.git@posteo.net";
+    github = "LAURAilway";
+    githubId = 118690640;
+    name = "Laura";
+  };
   laurent-f1z1 = {
     email = "laurent.nixpkgs@fainsin.bzh";
     github = "Laurent2916";
diff --git a/pkgs/applications/misc/harsh/default.nix b/pkgs/applications/misc/harsh/default.nix
index 2f20fa9be8e88..43fc567e6725e 100644
--- a/pkgs/applications/misc/harsh/default.nix
+++ b/pkgs/applications/misc/harsh/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/wakatara/harsh";
     description = "CLI habit tracking for geeks";
     license = licenses.mit;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ LAURAilway ];
     platforms = platforms.linux;
     mainProgram = "harsh";
   };
