From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.txaio: 20.4.1 -> 21.2.1
Date: Fri, 19 Mar 2021 21:19:59 +0000
Message-ID: <116971.patch.f4a031764a33@nixpkgs.nixlore.dev>
In-Reply-To: <116971@nixpkgs.nixlore.dev>
References: <116971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116971/commits/f4a031764a33e9433096410f949ee999321e14aa
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/txaio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/txaio/default.nix b/pkgs/development/python-modules/txaio/default.nix
index 814b6234ee3b..02124285c57b 100644
--- a/pkgs/development/python-modules/txaio/default.nix
+++ b/pkgs/development/python-modules/txaio/default.nix
@@ -2,12 +2,12 @@
 
 buildPythonPackage rec {
   pname = "txaio";
-  version = "20.4.1";
+  version = "21.2.1";
   disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "17938f2bca4a9cabce61346758e482ca4e600160cbc28e861493eac74a19539d";
+    sha256 = "1j0xpa6lrl0g9hbvwqkrlfkx522yvx4bgpdr9lf3y8w0ars8jvvx";
   };
 
   checkInputs = [ pytest mock ];
