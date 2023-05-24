From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microsoft-edge: 113.0.1774.42 -> 113.0.1774.50
Date: Wed, 24 May 2023 11:26:46 +0000
Message-ID: <233806.patch.729a169debd0@nixpkgs.nixlore.dev>
In-Reply-To: <233806@nixpkgs.nixlore.dev>
References: <233806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233806/commits/729a169debd08243b5c79cbbd3b6d95c5ee341aa
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/microsoft-edge/default.nix        | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/microsoft-edge/default.nix b/pkgs/applications/networking/browsers/microsoft-edge/default.nix
index 8bf2c2eab60d..16b7bb061fee 100644
--- a/pkgs/applications/networking/browsers/microsoft-edge/default.nix
+++ b/pkgs/applications/networking/browsers/microsoft-edge/default.nix
@@ -1,15 +1,15 @@
 {
   stable = import ./browser.nix {
     channel = "stable";
-    version = "113.0.1774.42";
+    version = "113.0.1774.50";
     revision = "1";
-    sha256 = "sha256-gd9ub3WppnYuK7Ul57r66+ioYHCopz8MoDdxqWb3Ukg=";
+    sha256 = "sha256-5QKIVh/y3CBPlWUbrudvC2NHfJGB5nGsu/4tUfCOCYM=";
   };
   beta = import ./browser.nix {
     channel = "beta";
-    version = "114.0.1823.18";
+    version = "114.0.1823.24";
     revision = "1";
-    sha256 = "sha256-58oe/82jad0v+cqR1l5NZjdAI0EJDyICMR1l6z2DLsE=";
+    sha256 = "sha256-AT3jkuNXcVoKx98BJtONm06oO/kUyV0E7DVvkzPOfGE=";
   };
   dev = import ./browser.nix {
     channel = "dev";
