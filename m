From: "Michiel Boekhoff" <michielalexanderb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] androidStudioPackages.beta: 2020.3.1.16 -> 2020.3.1.20
Date: Sat, 17 Jul 2021 14:28:55 +0000
Message-ID: <130457.patch.641d8ef0137e@nixpkgs.nixlore.dev>
In-Reply-To: <130457@nixpkgs.nixlore.dev>
References: <130457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130457/commits/641d8ef0137e111608631256826b7ab28697fa47
X-GitHub-Login: michielboekhoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index e0cf5138310a..d96fc2928b4f 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -14,8 +14,8 @@ let
     sha256Hash = "074y6i0h8zamjgvvs882im44clds3g6aq8rssl7sq1wx6hrn5q36";
   };
   betaVersion = {
-    version = "2020.3.1.16"; # "Android Studio Arctic Fox (2020.3.1) Beta 1"
-    sha256Hash = "0mp1cmxkqc022nv8cggywbwcf8lp6r802nh8hcw5j00hcdnhkcq0";
+    version = "2020.3.1.20"; # "Android Studio Arctic Fox (2020.3.1) Beta 5"
+    sha256Hash = "0swcsjx29ar4b0c8yhbynshqdn2sv94ga58h2nrc99927vp17g85";
   };
   latestVersion = { # canary & dev
     version = "2021.1.1.1"; # "Android Studio Bumblebee (2021.1.1) Canary 1"
