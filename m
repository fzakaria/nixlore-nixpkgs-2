From: "Fabian Geiselhart" <me@f4814n.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] razergenie: 0.8.1 -> 0.9.0
Date: Thu, 17 Sep 2020 20:14:57 +0000
Message-ID: <98178.patch.0d1915282552@nixpkgs.nixlore.dev>
In-Reply-To: <98178@nixpkgs.nixlore.dev>
References: <98178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98178/commits/0d191528255230c8536ac26888f6fad76ece9d59
X-GitHub-Login: f4814
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/razergenie/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/razergenie/default.nix b/pkgs/applications/misc/razergenie/default.nix
index 9042ab38e758..c0fd2dbeaed4 100644
--- a/pkgs/applications/misc/razergenie/default.nix
+++ b/pkgs/applications/misc/razergenie/default.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  version = "0.8.1";
+  version = "0.9.0";
   pname = "razergenie";
 
 in stdenv.mkDerivation {
@@ -15,7 +15,7 @@ in stdenv.mkDerivation {
     owner = "z3ntu";
     repo = "RazerGenie";
     rev = "v${version}";
-    sha256 = "1ggxnaidxbbpkv1h3zwwyci6886sssgslk5adbikbhz9kc9qg239";
+    sha256 = "RI2wJ6Y5Jza3Q075QYkg4t1EyCCgNg7AVqtphI3YtJ8=";
   };
 
   nativeBuildInputs = [
