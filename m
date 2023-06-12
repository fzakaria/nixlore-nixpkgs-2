From: "ppenguin" <hieronymusv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] platformio 6.1{6,7} -> 6.1.11 [incl. py module fix]
Date: Mon, 12 Jun 2023 08:30:07 +0000
Message-ID: <237313.patch.941c92951310@nixpkgs.nixlore.dev>
In-Reply-To: <237313@nixpkgs.nixlore.dev>
References: <237313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237313/commits/941c929513100727cd36e7772592e9eca9876dcd
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/platformio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/platformio/default.nix b/pkgs/development/python-modules/platformio/default.nix
index 26c3b5a8f9a2..3838b89a27b1 100644
--- a/pkgs/development/python-modules/platformio/default.nix
+++ b/pkgs/development/python-modules/platformio/default.nix
@@ -8,14 +8,14 @@
 with python3.pkgs; buildPythonPackage rec {
   pname = "platformio";
 
-  version = "6.1.7";
+  version = "6.1.11";
 
   # pypi tarballs don't contain tests - https://github.com/platformio/platformio-core/issues/1964
   src = fetchFromGitHub {
     owner = "platformio";
     repo = "platformio-core";
     rev = "v${version}";
-    sha256 = "sha256-nrJwyoiBbOgRC9ag1V7EdhWxf5mrRaPqZuvMfETYxwc=";
+    sha256 = "sha256-nrJwyoiBbOgRC8ag1V7EdhWxf5mrRaPqZuvMfETYxwc=";
   };
 
   # outputs = [ "out" ];
