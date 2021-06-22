From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/python-louvain/default.nix
Date: Tue, 22 Jun 2021 18:09:57 +0000
Message-ID: <127818.patch.8a2226ca1a94@nixpkgs.nixlore.dev>
In-Reply-To: <127818@nixpkgs.nixlore.dev>
References: <127818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127818/commits/8a2226ca1a941e2daded315d5324d633b15330bb
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-louvain/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/python-louvain/default.nix b/pkgs/development/python-modules/python-louvain/default.nix
index 6d22c1fd845a..56511230fa2f 100644
--- a/pkgs/development/python-modules/python-louvain/default.nix
+++ b/pkgs/development/python-modules/python-louvain/default.nix
@@ -15,6 +15,9 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ networkx numpy ];
 
+  # no tests
+  doCheck = false;
+
   pythonImportsCheck = [ "community" ];
 
   meta = with lib; {
