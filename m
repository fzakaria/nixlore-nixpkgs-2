From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] style(jinja2-git): reorder fields
Date: Thu, 19 Aug 2021 21:58:42 +0000
Message-ID: <134889.patch.8f09ca38e72e@nixpkgs.nixlore.dev>
In-Reply-To: <134889@nixpkgs.nixlore.dev>
References: <134889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134889/commits/8f09ca38e72ef6b076acd2de98e2056ba79e786e
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/jinja2_git/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/jinja2_git/default.nix b/pkgs/development/python-modules/jinja2_git/default.nix
index d84a29aafd92..1156e7a2c7ea 100644
--- a/pkgs/development/python-modules/jinja2_git/default.nix
+++ b/pkgs/development/python-modules/jinja2_git/default.nix
@@ -6,8 +6,8 @@
 }:
 
 buildPythonPackage rec {
-  version = "1.1.0";
   pname = "jinja2-git";
+  version = "1.1.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
