From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] folly: use hash instead of sha256
Date: Wed, 04 Oct 2023 06:20:26 +0000
Message-ID: <258942.patch.f74803c3217b@nixpkgs.nixlore.dev>
In-Reply-To: <258942@nixpkgs.nixlore.dev>
References: <258942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258942/commits/f74803c3217b33ffee4473ede2995e2dae2965b1
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/development/libraries/folly/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/folly/default.nix b/pkgs/development/libraries/folly/default.nix
index 55668a356b08..b659ec6a94c8 100644
--- a/pkgs/development/libraries/folly/default.nix
+++ b/pkgs/development/libraries/folly/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     owner = "facebook";
     repo = "folly";
     rev = "v${version}";
-    sha256 = "sha256-s2havLUpmnYP6shCDtcqblGTqFq1nGsfHWd8b8A0t7Y=";
+    hash = "sha256-s2havLUpmnYP6shCDtcqblGTqFq1nGsfHWd8b8A0t7Y=";
   };
 
   nativeBuildInputs = [
