From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.keyrings-alt: normalize pname
Date: Fri, 25 Aug 2023 10:33:59 +0000
Message-ID: <251344.patch.37ef7f9aace0@nixpkgs.nixlore.dev>
In-Reply-To: <251344@nixpkgs.nixlore.dev>
References: <251344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251344/commits/37ef7f9aace0268fc4d3882c6326ac19a9a4a7c5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/keyrings-alt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/keyrings-alt/default.nix b/pkgs/development/python-modules/keyrings-alt/default.nix
index aac7754c5c14c..443c4fa805fdf 100644
--- a/pkgs/development/python-modules/keyrings-alt/default.nix
+++ b/pkgs/development/python-modules/keyrings-alt/default.nix
@@ -11,7 +11,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "keyrings.alt";
+  pname = "keyrings-alt";
   version = "4.2.0";
   format = "pyproject";
   disabled = isPy27;
