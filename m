From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/phik/default.nix
Date: Thu, 12 May 2022 20:08:56 +0000
Message-ID: <172751.patch.29bfa538b65c@nixpkgs.nixlore.dev>
In-Reply-To: <172751@nixpkgs.nixlore.dev>
References: <172751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172751/commits/29bfa538b65cd02b758705be4bef590247f13dfa
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/phik/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/phik/default.nix b/pkgs/development/python-modules/phik/default.nix
index 498856cdb30e..2e0dc2b8b267 100644
--- a/pkgs/development/python-modules/phik/default.nix
+++ b/pkgs/development/python-modules/phik/default.nix
@@ -58,7 +58,7 @@ buildPythonPackage rec {
   pythonImportCheck = [ "phik" ];
 
   postInstall = ''
-  rm -r $out/bin
+    rm -r $out/bin
   '';
 
   meta = with lib; {
