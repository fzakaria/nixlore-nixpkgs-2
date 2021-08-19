From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] jinja2-git: use an unstable version
Date: Thu, 19 Aug 2021 21:58:44 +0000
Message-ID: <134889.patch.3de7cd9018e9@nixpkgs.nixlore.dev>
In-Reply-To: <134889@nixpkgs.nixlore.dev>
References: <134889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134889/commits/3de7cd9018e9be7c11b9d4cac278f621080bbcdc
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jinja2_git/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/jinja2_git/default.nix b/pkgs/development/python-modules/jinja2_git/default.nix
index 1156e7a2c7ea..59b34f6a4fb3 100644
--- a/pkgs/development/python-modules/jinja2_git/default.nix
+++ b/pkgs/development/python-modules/jinja2_git/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "jinja2-git";
-  version = "1.1.0";
+  version = "unstable-2021-07-20";
   format = "pyproject";
 
   src = fetchFromGitHub {
