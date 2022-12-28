From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 96/97] python310Packages.google-cloud-datastore: remove duplicate entry
Date: Wed, 28 Dec 2022 12:15:32 +0000
Message-ID: <208101.patch.3c02ba1b811b@nixpkgs.nixlore.dev>
In-Reply-To: <208101@nixpkgs.nixlore.dev>
References: <208101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208101/commits/3c02ba1b811b83e3ffd6a70158a5728e3ca8007b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-datastore/default.nix       | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-datastore/default.nix b/pkgs/development/python-modules/google-cloud-datastore/default.nix
index 8da81a155a30..72b9d4efb80e 100644
--- a/pkgs/development/python-modules/google-cloud-datastore/default.nix
+++ b/pkgs/development/python-modules/google-cloud-datastore/default.nix
@@ -38,12 +38,6 @@ buildPythonPackage rec {
     ];
   };
 
-  passthru.optional-dependencies = {
-    libcst = [
-      libcst
-    ];
-  };
-
   checkInputs = [
     google-cloud-testutils
     mock
