From: "Vladimir Korolev" <balodja@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupyterhub: refix running locally
Date: Fri, 17 Sep 2021 14:18:36 +0000
Message-ID: <138285.patch.0cc2ee973df3@nixpkgs.nixlore.dev>
In-Reply-To: <138285@nixpkgs.nixlore.dev>
References: <138285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138285/commits/0cc2ee973df3a8c6cb19848465f2807774e24315
X-GitHub-Login: balodja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupyterhub/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/jupyterhub/default.nix b/pkgs/development/python-modules/jupyterhub/default.nix
index a90fa0eb9a13..3ad936ea3790 100644
--- a/pkgs/development/python-modules/jupyterhub/default.nix
+++ b/pkgs/development/python-modules/jupyterhub/default.nix
@@ -119,6 +119,7 @@ buildPythonPackage rec {
     entrypoints
     jinja2
     jupyter-telemetry
+    notebook  # needed for local run, see PR #58542
     oauthlib
     pamela
     prometheus-client
