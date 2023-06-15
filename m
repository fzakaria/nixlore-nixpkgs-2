From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/w3lib/default.nix
Date: Thu, 15 Jun 2023 21:46:23 +0000
Message-ID: <238004.patch.9bd307cf97b0@nixpkgs.nixlore.dev>
In-Reply-To: <238004@nixpkgs.nixlore.dev>
References: <238004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238004/commits/9bd307cf97b0c44a30e57303547021ba57987b89
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Mario Rodas <marsam@users.noreply.github.com>
---
 pkgs/development/python-modules/w3lib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/w3lib/default.nix b/pkgs/development/python-modules/w3lib/default.nix
index a8edf965cb6b..08ce68fdd616 100644
--- a/pkgs/development/python-modules/w3lib/default.nix
+++ b/pkgs/development/python-modules/w3lib/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     "w3lib"
   ];
 
-  disabledTests = lib.optional (pythonAtLeast "3.11") [
+  disabledTests = lib.optionals (pythonAtLeast "3.11") [
     # regressed on Python 3.11.4
     # https://github.com/scrapy/w3lib/issues/212
     "test_safe_url_string_url"
