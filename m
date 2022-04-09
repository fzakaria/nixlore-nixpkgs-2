From: "Michiel Boekhoff" <michielalexanderb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] androidStudioPackages.beta: 2021.2.1.8 -> 2021.2.1.11
Date: Sat, 09 Apr 2022 19:37:53 +0000
Message-ID: <168036.patch.61069589c24f@nixpkgs.nixlore.dev>
In-Reply-To: <168036@nixpkgs.nixlore.dev>
References: <168036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168036/commits/61069589c24fc7f7bd09f8599b1699a1c8830ee6
X-GitHub-Login: michielboekhoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index d36c7b9d9460..8cd44ed8b685 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -13,8 +13,8 @@ let
     sha256Hash = "1kxb19qf7bs5lyfgr8vamakp1nf2wlxlwwni1kihza67ib6hcxdk";
   };
   betaVersion = {
-    version = "2021.2.1.8"; # "Android Studio Chipmunk (2021.2.1) Beta 1"
-    sha256Hash = "bPfs4kw7czG9CbEgrzn0bQXdT03jyqPVqtaIuVBFSmc=";
+    version = "2021.2.1.11"; # "Android Studio Chipmunk (2021.2.1) Beta 4"
+    sha256Hash = "0in8x6v957y9hsnz5ak845pdpvgvnvlm0s6r9y8f27zkm947vbjd";
   };
   latestVersion = { # canary & dev
     version = "2021.3.1.1"; # "Android Studio Dolphin (2021.3.1) Canary 1"
