From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/lizard/default.nix
Date: Wed, 17 Aug 2022 18:39:37 +0000
Message-ID: <187155.patch.9172d3b2de23@nixpkgs.nixlore.dev>
In-Reply-To: <187155@nixpkgs.nixlore.dev>
References: <187155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187155/commits/9172d3b2de2377084058dc8d463399f8a78b7b9c
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lizard/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lizard/default.nix b/pkgs/development/python-modules/lizard/default.nix
index c425c8078818..801b77c0fcb0 100644
--- a/pkgs/development/python-modules/lizard/default.nix
+++ b/pkgs/development/python-modules/lizard/default.nix
@@ -19,13 +19,13 @@ buildPythonPackage rec {
     sha256 = "sha256-4jq6gXpI1hFtX7ka2c/qQ+S6vZCThKOGhQwJ2FOYItY=";
   };
 
+  propagatedBuildInputs = [ jinja2 ];
+
   checkInputs = [
     pytestCheckHook
     mock
   ];
 
-  propagatedBuildInputs = [ jinja2 ];
-
   pythonImportsCheck = [
     "lizard"
   ];
