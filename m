From: "Armijn Hemel" <armijn@tjaldur.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlsh: 4.5.0 -> 4.6.0
Date: Wed, 12 May 2021 17:16:16 +0000
Message-ID: <122745.patch.974a9f168af9@nixpkgs.nixlore.dev>
In-Reply-To: <122745@nixpkgs.nixlore.dev>
References: <122745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122745/commits/974a9f168af97e03ca8a8c1d45a42e48303c2ddd
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tlsh/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tlsh/default.nix b/pkgs/development/python-modules/tlsh/default.nix
index fbe474166c11..9f78692c20ce 100644
--- a/pkgs/development/python-modules/tlsh/default.nix
+++ b/pkgs/development/python-modules/tlsh/default.nix
@@ -6,13 +6,13 @@
 
 buildPythonPackage {
   pname = "tlsh";
-  version = "4.5.0";
+  version = "4.6.0";
 
   src = fetchFromGitHub {
     owner = "trendmicro";
     repo = "tlsh";
-    rev = "f2bb7a97cfb0f9418a750ba92c182d1091e6c159";
-    sha256 = "1kxfhdwqjd4pjdlr1gjh2am8mxpaqmfq7rrxkjfi0mbisl1krkwb";
+    rev = "b2ff80316a66bbb6f4560df12bdf5d00461f491f";
+    sha256 = "1hrg0c0nlgaapgn1x3pa4f18512vjfigcj3xzm1829icwj49ybz4";
   };
 
   nativeBuildInputs = [ cmake ];
