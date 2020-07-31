From: "galagora" <lightningstrikeiv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidStudioPackages.beta: 4.0.1.14 -> 4.0.1.15
Date: Fri, 31 Jul 2020 18:20:13 +0000
Message-ID: <94364.patch.8a2c3007993b@nixpkgs.nixlore.dev>
In-Reply-To: <94364@nixpkgs.nixlore.dev>
References: <94364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94364/commits/8a2c3007993bb249223e774c46f32b324df528e6
X-GitHub-Login: Galagora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index c699f111e1e0..5bf15db0dc7c 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -13,9 +13,9 @@ let
     sha256Hash = "15vm7fvi8c286wx9f28z6ysvm8wqqda759qql0zy9simwx22gy7j";
   };
   betaVersion = {
-    version = "4.1.0.14"; # "Android Studio 4.1 Beta 4"
-    build = "201.6667167";
-    sha256Hash = "11lkwcbzdl86cyz4lci65cx9z5jjhrc4z40maqx2r5hw1xka9290";
+    version = "4.1.0.15"; # Android Studio 4.1.0.15 Beta 5
+    build = "201.6692364"; # Beta build number
+    sha256Hash = "16gn3yz6fld717slzhdpz49hpl4vi4bk0yda6z5gbnig1a6lh81q"; # Beta SHA
   };
   latestVersion = { # canary & dev
     version = "4.2.0.5"; # "Android Studio 4.2 Canary 5"
