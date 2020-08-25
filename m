From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] python: pq: 1.8.1 -> 1.8.2
Date: Tue, 25 Aug 2020 13:04:22 +0000
Message-ID: <96280.patch.28e73d9956d8@nixpkgs.nixlore.dev>
In-Reply-To: <96280@nixpkgs.nixlore.dev>
References: <96280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96280/commits/28e73d9956d866105824b99d3ec090fc10885861
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pq/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pq/default.nix b/pkgs/development/python-modules/pq/default.nix
index 1227a6749883..75a722d831ee 100644
--- a/pkgs/development/python-modules/pq/default.nix
+++ b/pkgs/development/python-modules/pq/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "pq";
-  version = "1.8.1";
+  version = "1.8.2";
   disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "9e2c0195488263902ebc9da8df6c82bebe4ee32c79d9ecd0cdc2945afbf7ad32";
+    sha256 = "f54143844e73f4182532e68548dee447dd78dd00310a087e8cdee756d476a173";
   };
 
   # psycopg2cffi is compatible with psycopg2 and author states that
