From: =?utf-8?q?Jelmer_Vernoo=C4=B3?= <jelmer@jelmer.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python2Packages.dulwich: Fix the homepage.
Date: Fri, 05 Mar 2021 23:54:53 +0000
Message-ID: <115217.patch.26f06f8ec68b@nixpkgs.nixlore.dev>
In-Reply-To: <115217@nixpkgs.nixlore.dev>
References: <115217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115217/commits/26f06f8ec68b2bee5c015f0b7e9308c92e1a6a32
X-GitHub-Login: jelmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dulwich/0_19.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dulwich/0_19.nix b/pkgs/development/python-modules/dulwich/0_19.nix
index f0d3bad7a04f..9a09c7cc75dd 100644
--- a/pkgs/development/python-modules/dulwich/0_19.nix
+++ b/pkgs/development/python-modules/dulwich/0_19.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Simple Python implementation of the Git file formats and protocols";
-    homepage = "https://samba.org/~jelmer/dulwich/";
+    homepage = "https://www.dulwich.io/";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ koral ];
   };
