From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] owamp: 3.5.6 -> 5.0.4
Date: Thu, 10 Aug 2023 12:04:27 +0000
Message-ID: <248339.patch.39b560bba987@nixpkgs.nixlore.dev>
In-Reply-To: <248339@nixpkgs.nixlore.dev>
References: <248339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248339/commits/39b560bba9870076f8e3230f96d41bb151e2edb4
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/owamp/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/owamp/default.nix b/pkgs/applications/networking/owamp/default.nix
index 785fa6886a86..8730f312381c 100644
--- a/pkgs/applications/networking/owamp/default.nix
+++ b/pkgs/applications/networking/owamp/default.nix
@@ -3,9 +3,8 @@
 
 stdenv.mkDerivation rec {
   pname = "owamp";
-  version = "3.5.6";
-  nativeBuildInputs = [ autoconf automake ];
-  buildInputs = [ mandoc ];
+  version = "5.0.4";
+
   src = fetchFromGitHub {
     owner = "perfsonar";
     repo = "owamp";
@@ -14,6 +13,9 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
+  nativeBuildInputs = [ autoconf automake ];
+  buildInputs = [ mandoc ];
+
   preConfigure = ''
     I2util/bootstrap.sh
     ./bootstrap
