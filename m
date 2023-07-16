From: "marble" <git@computer-in.love>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add marble
Date: Sun, 16 Jul 2023 16:59:07 +0000
Message-ID: <243828.patch.6c6c961dd4e2@nixpkgs.nixlore.dev>
In-Reply-To: <243828@nixpkgs.nixlore.dev>
References: <243828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243828/commits/6c6c961dd4e27ae3ead5df45ee6c2312fcccd163
X-GitHub-Login: cyber-murmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 pkgs/top-level/all-packages.nix | 2 ++
 2 files changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 371a839de295..79aaebc9eb0e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10090,6 +10090,13 @@
     githubId = 1651325;
     name = "maralorn";
   };
+  marble = {
+    email = "marble@computer-in.love";
+    matrix = "@marble:chaos.jetzt";
+    github = "cyber-murmel";
+    githubId = 30078229;
+    name = "marble";
+  };
   marcus7070 = {
     email = "marcus@geosol.com.au";
     github = "marcus7070";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30dd839efe0d..b27f996ccfbd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18855,6 +18855,8 @@ with pkgs;
 
   md-tangle = callPackage ../development/tools/literate-programming/md-tangle { };
 
+  minichlink = callPackage ../development/embedded/minichlink { };
+
   # NOTE: Override and set useIcon = false to use Awk instead of Icon.
   noweb = callPackage ../development/tools/literate-programming/noweb { };
 
