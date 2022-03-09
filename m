From: "yuu" <yuuyin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] osrmt: 1.8 -> unstable-2020-04-24
Date: Wed, 09 Mar 2022 01:44:30 +0000
Message-ID: <163400.patch.1d7778668a94@nixpkgs.nixlore.dev>
In-Reply-To: <163400@nixpkgs.nixlore.dev>
References: <163400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163400/commits/1d7778668a94e074a246f008fb918d673c3a67a6
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/engineering/osrmt/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/engineering/osrmt/default.nix b/pkgs/applications/science/engineering/osrmt/default.nix
index 6e15535a8b6f..26b5aaf5a6bf 100644
--- a/pkgs/applications/science/engineering/osrmt/default.nix
+++ b/pkgs/applications/science/engineering/osrmt/default.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation rec {
   pname = "osrmt";
-  version = "1.8";
+  version = "unstable-2020-04-24";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
-    rev = version;
-    sha256 = "sha256-A+QkXH/XZEqQs+8jT1RA5rO6iKxRAsxRtQ7EPpbRtfo=";
+    rev = "b4909cd81e53244c15fe4e1a9218a91e37f2965a";
+    sha256 = "sha256-MS8CkuhXrwaQqJKcNL9tDybZ/YdNpINaR5mT35xRTFs=";
   };
 
   nativeBuildInputs = [
