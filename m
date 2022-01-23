From: "Scott Little" <jupiter@m.rdis.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gay: refactor python packaging method
Date: Sun, 23 Jan 2022 19:51:25 +0000
Message-ID: <156354.patch.8718a35c5f57@nixpkgs.nixlore.dev>
In-Reply-To: <156354@nixpkgs.nixlore.dev>
References: <156354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156354/commits/8718a35c5f57f29bbd889677cd898ff458cfec40
X-GitHub-Login: CodeLongAndProsper90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/gay/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/gay/default.nix b/pkgs/tools/misc/gay/default.nix
index f2ab2ce6d9e3..3c034e43a8e9 100644
--- a/pkgs/tools/misc/gay/default.nix
+++ b/pkgs/tools/misc/gay/default.nix
@@ -1,6 +1,6 @@
 { lib, python39Packages, fetchFromGitHub }:
 
-python39Packages.buildPythonPackage rec {
+python39Packages.buildPythonApplication rec {
   name = "gay";
   version = "1.2.8";
 
