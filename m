From: "Lorenz Leutgeb" <lorenz@leutgeb.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gradle: 7-rc-1 -> 7-rc-2
Date: Wed, 24 Mar 2021 11:56:44 +0000
Message-ID: <117462.patch.08f25fd4b081@nixpkgs.nixlore.dev>
In-Reply-To: <117462@nixpkgs.nixlore.dev>
References: <117462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117462/commits/08f25fd4b0812b55a6f36476cd49a061c44582df
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/gradle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 4ef81808abd1..993bd6684639 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -65,9 +65,9 @@ in rec {
   gradle_latest = gradle_6_8;
 
   gradle_7 = gradleGen (gradleSpec {
-    version = "7.0-rc-1";
+    version = "7.0-rc-2";
     nativeVersion = "0.22-milestone-11";
-    sha256 = "147cxm03ka95d0nv5kf6rz9jdzjmkl7d1n271rgg0rdhssshgf0j";
+    sha256 = "0gzvigyvwwizx90vnzhdnbm5rdaki11inxna11s4y67xkn8hrnx5";
   });
 
   gradle_6_8 = gradleGen (gradleSpec {
