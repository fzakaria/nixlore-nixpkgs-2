From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipenv: 2022.4.8 -> 2022.4.20
Date: Thu, 21 Apr 2022 08:27:31 +0000
Message-ID: <169554.patch.79586b2e7d62@nixpkgs.nixlore.dev>
In-Reply-To: <169554@nixpkgs.nixlore.dev>
References: <169554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169554/commits/79586b2e7d62c9b26c99beaa62ba8a4cd7210099
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pipenv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/pipenv/default.nix b/pkgs/development/tools/pipenv/default.nix
index e0d73d7f8f07..6844be77a82f 100644
--- a/pkgs/development/tools/pipenv/default.nix
+++ b/pkgs/development/tools/pipenv/default.nix
@@ -19,11 +19,11 @@ let
 
 in buildPythonApplication rec {
   pname = "pipenv";
-  version = "2022.4.8";
+  version = "2022.4.20";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-U1Yr9p2eUjj5mh4hAcNWdGscCu+l3OubioSlo+IB3g0=";
+    sha256 = "sha256-+RAdP5o46SlqM2MKXtKd7k1fJmHRmd2aYAcfDEny5DI=";
   };
 
   LC_ALL = "en_US.UTF-8";
