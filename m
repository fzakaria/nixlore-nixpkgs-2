From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.pycmarkgfm: add format attribute
Date: Tue, 22 Nov 2022 21:31:55 +0000
Message-ID: <202426.patch.3296a4be033f@nixpkgs.nixlore.dev>
In-Reply-To: <202426@nixpkgs.nixlore.dev>
References: <202426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202426/commits/3296a4be033fcc9632973e0aee496cbf08c236f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycmarkgfm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pycmarkgfm/default.nix b/pkgs/development/python-modules/pycmarkgfm/default.nix
index 5ccfde2c06b8..9dc1542133e5 100644
--- a/pkgs/development/python-modules/pycmarkgfm/default.nix
+++ b/pkgs/development/python-modules/pycmarkgfm/default.nix
@@ -3,6 +3,7 @@
 buildPythonPackage rec {
   pname = "pycmarkgfm";
   version = "1.2.0";
+  format = "setuptools";
   disabled = isPy27;
 
   src = fetchPypi {
