From: "Michiel Boekhoff" <michielalexanderb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] androidStudioPackages.stable: 4.2.1.0 -> 4.2.2.0
Date: Sat, 17 Jul 2021 14:28:57 +0000
Message-ID: <130457.patch.51d2b9011be6@nixpkgs.nixlore.dev>
In-Reply-To: <130457@nixpkgs.nixlore.dev>
References: <130457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130457/commits/51d2b9011be6d05b8674f70729c27728f7be4beb
X-GitHub-Login: michielboekhoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index fa7081a83746..0ead5ff670c2 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -9,9 +9,9 @@ let
     inherit buildFHSUserEnv;
   };
   stableVersion = {
-    version = "4.2.1.0"; # "Android Studio 4.2.1"
-    build = "202.7351085";
-    sha256Hash = "074y6i0h8zamjgvvs882im44clds3g6aq8rssl7sq1wx6hrn5q36";
+    version = "4.2.2.0"; # "Android Studio 4.2.2"
+    build = "202.7486908";
+    sha256Hash = "18zc9xr2xmphj6m6a1ilwripmvqzplp2583afq1pzzz3cv5h8fvk";
   };
   betaVersion = {
     version = "2020.3.1.20"; # "Android Studio Arctic Fox (2020.3.1) Beta 5"
