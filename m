From: "Devan Carpenter" <git@dvn.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coyim: 0.3.11 -> 0.4
Date: Sat, 10 Sep 2022 12:03:27 +0000
Message-ID: <190665.patch.603e7464b7c3@nixpkgs.nixlore.dev>
In-Reply-To: <190665@nixpkgs.nixlore.dev>
References: <190665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190665/commits/603e7464b7c31b30a92e18dc47b1804055946d59
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/coyim/default.nix          | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/coyim/default.nix b/pkgs/applications/networking/instant-messengers/coyim/default.nix
index 7e2f2422573a..d7c3de726778 100644
--- a/pkgs/applications/networking/instant-messengers/coyim/default.nix
+++ b/pkgs/applications/networking/instant-messengers/coyim/default.nix
@@ -3,7 +3,7 @@
 
 buildGoPackage rec {
   pname = "coyim";
-  version = "0.3.11";
+  version = "0.4";
 
   goPackagePath = "github.com/coyim/coyim";
 
@@ -11,7 +11,7 @@ buildGoPackage rec {
     owner = "coyim";
     repo = "coyim";
     rev = "v${version}";
-    sha256 = "1g8nf56j17rdhhj7pv3ha1rb2mfc0mdvyzl35pgcki08w7iw08j3";
+    sha256 = "sha256-dpTU5Tx1pfUGZMt9QNEYDytgArhhvEvh1Yvj6IAjgeI=";
   };
 
   nativeBuildInputs = [ pkg-config wrapGAppsHook ];
@@ -23,6 +23,5 @@ buildGoPackage rec {
     homepage = "https://coy.im/";
     license = licenses.gpl3;
     platforms = platforms.linux;
-    broken = true; #fails to build with go >= 1.16
   };
 }
