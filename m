From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nativeBuildInputs
Date: Sat, 07 May 2022 17:55:22 +0000
Message-ID: <171979.patch.4d3d633d5349@nixpkgs.nixlore.dev>
In-Reply-To: <171979@nixpkgs.nixlore.dev>
References: <171979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171979/commits/4d3d633d5349af8164841f27cd735465d5c80c6c
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reportengine/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/reportengine/default.nix b/pkgs/development/python-modules/reportengine/default.nix
index 15e7ce6a7d85..6168f62d463d 100644
--- a/pkgs/development/python-modules/reportengine/default.nix
+++ b/pkgs/development/python-modules/reportengine/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     sha256 = "eb612994b7f364e872301b4569b544648e95e587d803284ddb5610efc8f2170f";
   };
 
-  buildInputs = [ flit ];
+  nativeBuildInputs = [ flit ];
 
   propagatedBuildInputs = [
     jinja2
