From: "Paul Mulders" <justinkb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] androidStudioPackages.beta: 2022.3.1.11 -> 2022.3.1.12
Date: Mon, 17 Apr 2023 11:37:01 +0000
Message-ID: <226627.patch.f1694fdedce6@nixpkgs.nixlore.dev>
In-Reply-To: <226627@nixpkgs.nixlore.dev>
References: <226627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226627/commits/f1694fdedce60560c0fda44e3fad8518942312f9
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index 5a3a0f300ae9..260f71ea6474 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -14,8 +14,8 @@ let
     sha256Hash = "sha256-zdhSxEmbX3QC30Tfxp6MpBj/yaaEyqs0BHR2/SyyTvw=";
   };
   betaVersion = {
-    version = "2022.3.1.11"; # "Android Studio Giraffe (2022.3.1) Canary 11"
-    sha256Hash = "sha256-hQ0t7EbM22Ah8zL6jllzj1HY/9nktk4xliTyGOqqgS4=";
+    version = "2022.3.1.12"; # "Android Studio Giraffe (2022.3.1) Beta 1"
+    sha256Hash = "sha256-Wy5iifscL1Ko7ZInx/uAvyJyM4cS6LfTYWxdJbZk6po=";
   };
   latestVersion = betaVersion;
 in {
