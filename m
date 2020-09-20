From: "meutraa" <paul@lost.host>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidStudioPackages.{dev,canary}: 4.2.0.10 -> 4.2.0.11
Date: Sun, 20 Sep 2020 12:18:15 +0000
Message-ID: <98318.patch.1cb38fb96f22@nixpkgs.nixlore.dev>
In-Reply-To: <98318@nixpkgs.nixlore.dev>
References: <98318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98318/commits/1cb38fb96f22891d5267c4da3860d642e1db9455
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index 964a1cd7ae1f..f35e695d1b67 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -19,9 +19,9 @@ let
     sha256Hash = "sha256-qbxmR9g8DSKzcP09bJuc+am79BSXWG39UQxFEb1bZ88=";
   };
   latestVersion = { # canary & dev
-    version = "4.2.0.10"; # "Android Studio 4.2 Canary 10"
-    build = "202.6811877";
-    sha256Hash = "sha256-ZKfETCECIOq+q/5N+I13ceb5dqGMGTXMGrqSeTL9KCc=";
+    version = "4.2.0.11"; # "Android Studio 4.2 Canary 11"
+    build = "202.6825553";
+    sha256Hash = "sha256-la3J0mgUxJA50l1PLr9FPMKI5QYkoBRriVyu3aVq7io=";
   };
 in {
   # Attributes are named by their corresponding release channels
