From: "dunklecat" <me@dunklecat.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] godot: 3.3.4 -> 3.4
Date: Fri, 12 Nov 2021 17:25:01 +0000
Message-ID: <145657.patch.bd084e9b2a40@nixpkgs.nixlore.dev>
In-Reply-To: <145657@nixpkgs.nixlore.dev>
References: <145657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145657/commits/bd084e9b2a40e654c5303740ff7735405349f5be
X-GitHub-Login: dunklecat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
index 71465758dcc6..a9b8cc3ef439 100644
--- a/pkgs/development/tools/godot/default.nix
+++ b/pkgs/development/tools/godot/default.nix
@@ -10,13 +10,13 @@ let
   };
 in stdenv.mkDerivation rec {
   pname = "godot";
-  version = "3.3.4";
+  version = "3.4";
 
   src = fetchFromGitHub {
     owner = "godotengine";
     repo = "godot";
     rev = "${version}-stable";
-    sha256 = "0pq87f9nsj9fs89aj7za3fcff1sky67imlsriy7jz84yb819kv8g";
+    sha256 = "0y542zla6msgxf31rd0349d9j3ya7f3njnwmmrh8lmzfgxx86qbx";
   };
 
   nativeBuildInputs = [ pkg-config ];
