From: "Raphael Borun Das Gupta" <git@raphael.dasgupta.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scrapy-fake-useragent: fix license
Date: Wed, 21 Oct 2020 20:05:51 +0000
Message-ID: <101278.patch.ea3c1403fa72@nixpkgs.nixlore.dev>
In-Reply-To: <101278@nixpkgs.nixlore.dev>
References: <101278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101278/commits/ea3c1403fa723d7858c8b49da1064db4d52eb1b1
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

which upstream changed to MIT with alecxe/scrapy-fake-useragent@0ea7614
---
 .../python-modules/scrapy-fake-useragent/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/scrapy-fake-useragent/default.nix b/pkgs/development/python-modules/scrapy-fake-useragent/default.nix
index d3bf05b09655..eae17dff39aa 100644
--- a/pkgs/development/python-modules/scrapy-fake-useragent/default.nix
+++ b/pkgs/development/python-modules/scrapy-fake-useragent/default.nix
@@ -16,6 +16,6 @@ buildPythonPackage rec {
   meta = with stdenv.lib; {
     description = "Random User-Agent middleware based on fake-useragent";
     homepage = "https://github.com/alecxe/scrapy-fake-useragent";
-    license = licenses.bsd3;
+    license = licenses.mit;
   };
 }
