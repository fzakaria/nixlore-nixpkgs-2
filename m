From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pymavlink: 2.4.37 -> 2.4.38
Date: Tue, 02 May 2023 19:26:02 +0000
Message-ID: <229525.patch.2778f6eeda2c@nixpkgs.nixlore.dev>
In-Reply-To: <229525@nixpkgs.nixlore.dev>
References: <229525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229525/commits/2778f6eeda2ca9959c960c211b9a935e3e205ef5
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymavlink/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymavlink/default.nix b/pkgs/development/python-modules/pymavlink/default.nix
index c8ccad6a52b5..b1365ed8f436 100644
--- a/pkgs/development/python-modules/pymavlink/default.nix
+++ b/pkgs/development/python-modules/pymavlink/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "pymavlink";
-  version = "2.4.37";
+  version = "2.4.38";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-dU561/kOBW++mrfzX/kqNVPgi7m/QniBrCJxBD/fZ1Y=";
+    hash = "sha256-Q0J9L5Ntsn1/8ZJ0MO9jXVpurW4IDQE9SVBV3iSTcPw=";
   };
 
   propagatedBuildInputs = [ future lxml ];
