From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipenv: 2022.4.8 -> 2022.4.21
Date: Sat, 23 Apr 2022 00:56:59 +0000
Message-ID: <169880.patch.eb43857314eb@nixpkgs.nixlore.dev>
In-Reply-To: <169880@nixpkgs.nixlore.dev>
References: <169880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169880/commits/eb43857314eb5b2bbec455abd053f10a5b5479d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pipenv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/pipenv/default.nix b/pkgs/development/tools/pipenv/default.nix
index e0d73d7f8f07..0632d0a3edd7 100644
--- a/pkgs/development/tools/pipenv/default.nix
+++ b/pkgs/development/tools/pipenv/default.nix
@@ -19,11 +19,11 @@ let
 
 in buildPythonApplication rec {
   pname = "pipenv";
-  version = "2022.4.8";
+  version = "2022.4.21";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-U1Yr9p2eUjj5mh4hAcNWdGscCu+l3OubioSlo+IB3g0=";
+    sha256 = "sha256-P5MineJaTDplgkn0hAe4DzR/B2ZAqf1QxHaih2IS94E=";
   };
 
   LC_ALL = "en_US.UTF-8";
