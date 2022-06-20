From: "ifurther" <55025025+ifurther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipenv: 2022.4.7 -> 2022.6.7
Date: Mon, 20 Jun 2022 13:28:20 +0000
Message-ID: <178326.patch.f6f03211698b@nixpkgs.nixlore.dev>
In-Reply-To: <178326@nixpkgs.nixlore.dev>
References: <178326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178326/commits/f6f03211698b83f76a9c6a084ac45a86030ebbc0
X-GitHub-Login: ifurther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pipenv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/pipenv/default.nix b/pkgs/development/tools/pipenv/default.nix
index e0d73d7f8f07..81c25fa235b2 100644
--- a/pkgs/development/tools/pipenv/default.nix
+++ b/pkgs/development/tools/pipenv/default.nix
@@ -19,11 +19,11 @@ let
 
 in buildPythonApplication rec {
   pname = "pipenv";
-  version = "2022.4.8";
+  version = "2022.6.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-U1Yr9p2eUjj5mh4hAcNWdGscCu+l3OubioSlo+IB3g0=";
+    sha256 = "sha256-asDnqLvgKFnUbFPAPT8zE2u/ScjH2abYGECeF6YE7aA=";
   };
 
   LC_ALL = "en_US.UTF-8";
