From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python311Packages.jupyterhub: add packing
Date: Sat, 03 Jun 2023 20:43:23 +0000
Message-ID: <235828.patch.535180c612ab@nixpkgs.nixlore.dev>
In-Reply-To: <235828@nixpkgs.nixlore.dev>
References: <235828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235828/commits/535180c612ab9b27c499d5f5fc035bf08de6e8b0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupyterhub/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/jupyterhub/default.nix b/pkgs/development/python-modules/jupyterhub/default.nix
index 82ecc45804a5..7b6a1d0522dc 100644
--- a/pkgs/development/python-modules/jupyterhub/default.nix
+++ b/pkgs/development/python-modules/jupyterhub/default.nix
@@ -19,6 +19,7 @@
 , nodePackages
 , notebook
 , oauthlib
+, packaging
 , pamela
 , playwright
 , prometheus-client
@@ -128,6 +129,7 @@ buildPythonPackage rec {
     jinja2
     jupyter-telemetry
     oauthlib
+    packaging
     pamela
     prometheus-client
     requests
