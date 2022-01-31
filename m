From: "Bruno Bzeznik" <Bruno.Bzeznik@imag.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/development/python-modules/asf-search/default.nix
Date: Mon, 31 Jan 2022 10:48:28 +0000
Message-ID: <157504.patch.2de3fa3253fe@nixpkgs.nixlore.dev>
In-Reply-To: <157504@nixpkgs.nixlore.dev>
References: <157504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157504/commits/2de3fa3253fe54d0fc564825dbecee504aacc54f
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/asf-search/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/asf-search/default.nix b/pkgs/development/python-modules/asf-search/default.nix
index 1102a8474f40..24173bd790da 100644
--- a/pkgs/development/python-modules/asf-search/default.nix
+++ b/pkgs/development/python-modules/asf-search/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "asf_search" ];
 
-  propagatedBuildInputs = [ pytz shapely importlib-metadata requests python-dateutil ];
-
   meta = with lib; {
     description = "Python wrapper for the ASF SearchAPI";
     homepage = "https://github.com/asfadmin/Discovery-asf_search";
