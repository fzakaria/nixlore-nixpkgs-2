From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] python314Packages.wikitextprocessor: fix version date
Date: Fri, 07 Aug 2026 01:27:30 +0000
Message-ID: <550063.patch.b850d8888314@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/b850d88883144a0272878127aa37831a948a0ac7
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tatuylonen/wikitextprocessor/commit/9d9a410c45c06d30239bcc0d8c1a57718a3f7a2c was made at 2026-03-09
---
 pkgs/development/python-modules/wikitextprocessor/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/wikitextprocessor/default.nix b/pkgs/development/python-modules/wikitextprocessor/default.nix
index 339a140c7026..1371374073a4 100644
--- a/pkgs/development/python-modules/wikitextprocessor/default.nix
+++ b/pkgs/development/python-modules/wikitextprocessor/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage {
   pname = "wikitextprocessor";
-  version = "0.4.96-unstable-2026-03-06";
+  version = "0.4.96-unstable-2026-03-09";
   pyproject = true;
 
   src = fetchFromGitHub {
