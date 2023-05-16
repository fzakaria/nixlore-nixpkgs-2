From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.lazy_import: drop marenz as maintainer
Date: Tue, 16 May 2023 10:04:41 +0000
Message-ID: <232201.patch.748d0ba77f89@nixpkgs.nixlore.dev>
In-Reply-To: <232201@nixpkgs.nixlore.dev>
References: <232201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232201/commits/748d0ba77f898a3db27edddf25be8083d7fd3e8d
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lazy_import/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/lazy_import/default.nix b/pkgs/development/python-modules/lazy_import/default.nix
index 997cc64ecba0..f3812f0723d0 100644
--- a/pkgs/development/python-modules/lazy_import/default.nix
+++ b/pkgs/development/python-modules/lazy_import/default.nix
@@ -37,6 +37,6 @@ buildPythonPackage rec {
     description = "A set of functions that load modules, and related attributes, in a lazy fashion";
     homepage = "https://github.com/mnmelo/lazy_import";
     license = licenses.gpl3Plus;
-    maintainers = [ maintainers.marenz ];
+    maintainers = [ ];
   };
 }
