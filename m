From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fava: add missing dependency on setuptools-scm
Date: Thu, 01 Apr 2021 09:14:35 +0000
Message-ID: <118218.patch.274cef31c58d@nixpkgs.nixlore.dev>
In-Reply-To: <118218@nixpkgs.nixlore.dev>
References: <118218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118218/commits/274cef31c58d7347d56ed91650f81441c38083fa
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/fava/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/office/fava/default.nix b/pkgs/applications/office/fava/default.nix
index b070683e6f2a..77208e05bd97 100644
--- a/pkgs/applications/office/fava/default.nix
+++ b/pkgs/applications/office/fava/default.nix
@@ -13,6 +13,7 @@ buildPythonApplication rec {
   };
 
   checkInputs = [ python3.pkgs.pytest ];
+  nativeBuildInputs = with python3.pkgs; [ setuptools-scm ];
   propagatedBuildInputs = with python3.pkgs;
     [
       Babel
