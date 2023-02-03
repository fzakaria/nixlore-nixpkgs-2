From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.deep-translator: relicense to asl20
Date: Fri, 03 Feb 2023 21:18:57 +0000
Message-ID: <214419.patch.0e52a5627ecf@nixpkgs.nixlore.dev>
In-Reply-To: <214419@nixpkgs.nixlore.dev>
References: <214419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214419/commits/0e52a5627ecfeaf036323cfa8c8e590c7fb105ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deep-translator/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/deep-translator/default.nix b/pkgs/development/python-modules/deep-translator/default.nix
index e01ada284958..eec2c9fd895c 100644
--- a/pkgs/development/python-modules/deep-translator/default.nix
+++ b/pkgs/development/python-modules/deep-translator/default.nix
@@ -38,7 +38,7 @@ buildPythonPackage rec {
     description = "Python tool to translate between different languages by using multiple translators";
     homepage = "https://deep-translator.readthedocs.io";
     changelog = "https://github.com/nidhaloff/deep-translator/releases/tag/v1.10.0";
-    license = licenses.mit;
+    license = licenses.asl20;
     maintainers = with maintainers; [ wolfangaukang ];
   };
 }
