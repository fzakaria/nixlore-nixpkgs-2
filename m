From: "meutraa" <paul@lost.host>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidStudioPackages.{dev,canary}: 4.2.0.12 -> 4.2.0.13
Date: Sat, 03 Oct 2020 12:33:32 +0000
Message-ID: <99469.patch.65e279292e81@nixpkgs.nixlore.dev>
In-Reply-To: <99469@nixpkgs.nixlore.dev>
References: <99469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99469/commits/65e279292e81f87702847688bb4620109367c11e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index 648b45631e10..f07854ca8a59 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -19,9 +19,9 @@ let
     sha256Hash = "sha256-qbxmR9g8DSKzcP09bJuc+am79BSXWG39UQxFEb1bZ88=";
   };
   latestVersion = { # canary & dev
-    version = "4.2.0.12"; # "Android Studio 4.2 Canary 12"
-    build = "202.6847140";
-    sha256Hash = "sha256-lt2069uAJdVlKg3fC2NmFFPoMmG5cAUnH9V4WRAawxk=";
+    version = "4.2.0.13"; # "Android Studio 4.2 Canary 13"
+    build = "202.6863838";
+    sha256Hash = "sha256-avkRelP5/sDXW7pdVrOknmb3PtR6XQEmQXivZFljpLc=";
   };
 in {
   # Attributes are named by their corresponding release channels
