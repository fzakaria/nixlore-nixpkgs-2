From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haruna: 0.8.0 -> 0.9.0
Date: Sat, 20 Aug 2022 18:30:39 +0000
Message-ID: <187628.patch.ca393d8c5af0@nixpkgs.nixlore.dev>
In-Reply-To: <187628@nixpkgs.nixlore.dev>
References: <187628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187628/commits/ca393d8c5af071b96a5de89f28a22a784d5fc818
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/haruna/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/haruna/default.nix b/pkgs/applications/video/haruna/default.nix
index ad01eab08a46..9b66bd5e6160 100644
--- a/pkgs/applications/video/haruna/default.nix
+++ b/pkgs/applications/video/haruna/default.nix
@@ -26,13 +26,13 @@
 
 mkDerivation rec {
   pname = "haruna";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitLab {
     owner = "multimedia";
     repo = "haruna";
     rev = "v${version}";
-    sha256 = "sha256-Lom9iQUKH3lQHrVK4dJzo+FG79xSCg0b4gY/KAevL6I=";
+    sha256 = "sha256-Mf3DZ5WN+iFwNzB5mXAGzaX3cgK+pi/4lCaXO6wyvmw=";
     domain = "invent.kde.org";
   };
 
