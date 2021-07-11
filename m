From: "joaquinito2048" <joaquinito2048@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] BiglyBT: init at v2.8.0.0
Date: Sun, 11 Jul 2021 08:51:03 +0000
Message-ID: <129916.patch.4c01d7295e68@nixpkgs.nixlore.dev>
In-Reply-To: <129916@nixpkgs.nixlore.dev>
References: <129916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129916/commits/4c01d7295e68366d14d35b11a9db1c120cd9e3c5
X-GitHub-Login: joaquinito2048
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/biglybt/default.nix             | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/p2p/biglybt/default.nix b/pkgs/applications/networking/p2p/biglybt/default.nix
index 36b678744c8a..cc88112b9e90 100644
--- a/pkgs/applications/networking/p2p/biglybt/default.nix
+++ b/pkgs/applications/networking/p2p/biglybt/default.nix
@@ -4,12 +4,12 @@ stdenv.mkDerivation rec {
   pname = "BiglyBT";
   version = "v2.8.0.0";
 
-    src = fetchFromGitHub {
-      owner = "BiglySoftware";
-      repo = "BiglyBT";
-      rev = "v2.8.0.0";
-      sha256 = "c05b488fcc48e98a568813f82a39b1a596efababadc77ca443e7f7a1007252f5";
-    };
+  src = fetchFromGitHub {
+    owner = "BiglySoftware";
+    repo = "BiglyBT";
+    rev = "v2.8.0.0"; 
+    sha256 = "c05b488fcc48e98a568813f82a39b1a596efababadc77ca443e7f7a1007252f5";
+  };
 
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ jdk ant ];
@@ -29,4 +29,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.all;
     maintainers = with maintainers; [ joaquinito2051 ];
   };
-}
\ No newline at end of file
+}
