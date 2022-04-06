From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.types-setuptools: 57.4.11 -> 57.4.12
Date: Wed, 06 Apr 2022 13:43:48 +0000
Message-ID: <167532.patch.5849d92abe72@nixpkgs.nixlore.dev>
In-Reply-To: <167532@nixpkgs.nixlore.dev>
References: <167532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167532/commits/5849d92abe72e293fb124527c162a527bcbc8cbd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-setuptools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-setuptools/default.nix b/pkgs/development/python-modules/types-setuptools/default.nix
index c59baea3c6e3..a628c9a0b1f1 100644
--- a/pkgs/development/python-modules/types-setuptools/default.nix
+++ b/pkgs/development/python-modules/types-setuptools/default.nix
@@ -5,12 +5,12 @@
 
 buildPythonPackage rec {
   pname = "types-setuptools";
-  version = "57.4.11";
+  version = "57.4.12";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-Ji90BuDH1wWta7RSa1t2H6UAv5nqt03oWsNZIYfWKTU=";
+    sha256 = "sha256-QVocIxAaBdoX62a+1dWoZXAuWmn3TGbb8a9kPc6Ukqs=";
   };
 
   # Module doesn't have tests
