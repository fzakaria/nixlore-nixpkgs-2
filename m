From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] python3Packages.workos: 10.9.0 -> 11.0.0
Date: Sun, 13 Dec 2026 11:35:15 +0000
Message-ID: <601807.patch.f42ae2873ce3@nixpkgs.nixlore.dev>
In-Reply-To: <601807@nixpkgs.nixlore.dev>
References: <601807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601807/commits/f42ae2873ce30180e387fd6bc10d4ea9e226ac77
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213113515.Ztvtyx2hIQDv-q9jstlTwuu4cIhVhttPFlrREzQeYI8@z>

Diff: https://github.com/workos/workos-python/compare/v10.9.0...v11.0.0

Changelog: https://github.com/workos/workos-python/blob/refs/tags/v11.0.0/CHANGELOG.md
---
 pkgs/development/python-modules/workos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/workos/default.nix b/pkgs/development/python-modules/workos/default.nix
index 88ccb52bb463..8dfda7193821 100644
--- a/pkgs/development/python-modules/workos/default.nix
+++ b/pkgs/development/python-modules/workos/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "workos";
-  version = "10.9.0";
+  version = "11.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "workos";
     repo = "workos-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NF7D93EhquwdnPd2mQpgRhXnaT5lLoTJx+CGMMKAkXc=";
+    hash = "sha256-rJb/faj38HNA1tzqZ0MJsl04Ke/L1P+zjLAduCx1njc=";
   };
 
   build-system = [ uv-build ];
