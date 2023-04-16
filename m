From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musikcube: 0.99.7 -> 0.99.8
Date: Sun, 16 Apr 2023 19:43:54 +0000
Message-ID: <226521.patch.19d467e5452a@nixpkgs.nixlore.dev>
In-Reply-To: <226521@nixpkgs.nixlore.dev>
References: <226521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226521/commits/19d467e5452abea8192dc023fce0c2cdc4d6e664
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/musikcube/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/musikcube/default.nix b/pkgs/applications/audio/musikcube/default.nix
index 1a7b1e2f879d..209e394af27d 100644
--- a/pkgs/applications/audio/musikcube/default.nix
+++ b/pkgs/applications/audio/musikcube/default.nix
@@ -32,13 +32,13 @@
 
 stdenv.mkDerivation rec {
   pname = "musikcube";
-  version = "0.99.7";
+  version = "0.99.8";
 
   src = fetchFromGitHub {
     owner = "clangen";
     repo = pname;
     rev = version;
-    sha256 = "sha256-bsvq48zTNafsQGFXVApCEWIL8H2RXiowalEu/W3DUu0=";
+    sha256 = "sha256-HBpgoFg6rd68r7K7VN3bgBBh1OodbkbpR6DuI7XkZL0=";
   };
 
   outputs = [ "out" "dev" ];
