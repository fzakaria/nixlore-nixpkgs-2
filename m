From: "Serge K" <newkozlukov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] opensfm: don't use obscure internals in changelog url
Date: Thu, 10 Mar 2022 17:37:53 +0000
Message-ID: <163584.patch.9354aafaf6fe@nixpkgs.nixlore.dev>
In-Reply-To: <163584@nixpkgs.nixlore.dev>
References: <163584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163584/commits/9354aafaf6fe69aa54bd5b26f4ca26c55511b813
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/opensfm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
index a0bd4bbca6d2..2e6bccecf51c 100644
--- a/pkgs/development/python-modules/opensfm/default.nix
+++ b/pkgs/development/python-modules/opensfm/default.nix
@@ -117,7 +117,7 @@ buildPythonPackage rec {
   meta = {
     maintainers = [ lib.maintainers.SomeoneSerge ];
     license = lib.licenses.bsd2;
-    changelog = "${src.meta.homepage}/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/mapillary/OpenSfM/blob/${src.rev}/CHANGELOG.md";
     description = "Open source Structure-from-Motion pipeline from Mapillary";
     homepage = "https://opensfm.org/";
   };
