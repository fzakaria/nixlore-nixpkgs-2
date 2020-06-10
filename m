From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.google_api_python_client: 1.9.1 -> 1.9.2
Date: Wed, 10 Jun 2020 21:37:03 +0000
Message-ID: <90096.patch.cae5e0312412@nixpkgs.nixlore.dev>
In-Reply-To: <90096@nixpkgs.nixlore.dev>
References: <90096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90096/commits/cae5e0312412415deaa1b80e4517706b5f7778f1
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-api-python-client/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-api-python-client/default.nix b/pkgs/development/python-modules/google-api-python-client/default.nix
index c70496b2b9fa..10100109db40 100644
--- a/pkgs/development/python-modules/google-api-python-client/default.nix
+++ b/pkgs/development/python-modules/google-api-python-client/default.nix
@@ -4,11 +4,11 @@
 
 buildPythonPackage rec {
   pname = "google-api-python-client";
-  version = "1.9.1";
+  version = "1.9.2";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0nfqf62g3l7ij779ind41p800ahdjijkhqx8nq6y029p98672c52";
+    sha256 = "1sdhnbwdaqb4zb47lcqdgj5hfc8imw4rs4kl78r1p2mkfln0493b";
   };
 
   # No tests included in archive
