From: "Hans Baier" <hansfbaier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fasm: use sri format for hash
Date: Fri, 25 Aug 2023 09:00:10 +0000
Message-ID: <251333.patch.5c99c217a61a@nixpkgs.nixlore.dev>
In-Reply-To: <251333@nixpkgs.nixlore.dev>
References: <251333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251333/commits/5c99c217a61ad8fb2205332f39bd9da4f0e71bac
X-GitHub-Login: hansfbaier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fasm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fasm/default.nix b/pkgs/development/python-modules/fasm/default.nix
index bdf7a3dc2ad75..5e582a9a1fc83 100644
--- a/pkgs/development/python-modules/fasm/default.nix
+++ b/pkgs/development/python-modules/fasm/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "3b840a6b1184b5f1568635b1adab28147947522707d41ceba02d5ed0a0877279";
+    hash = "sha256-O4QKaxGEtfFWhjWxrasoFHlHUicH1BzroC1e0KCHcnk=";
   };
 
   meta = with lib; {
