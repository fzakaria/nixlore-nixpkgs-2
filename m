From: "Jacek Generowicz" <jacg@my-post-office.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Don't skip checkPhase
Date: Wed, 20 Jan 2021 11:12:49 +0000
Message-ID: <110141.patch.843b30d38ac7@nixpkgs.nixlore.dev>
In-Reply-To: <110141@nixpkgs.nixlore.dev>
References: <110141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110141/commits/843b30d38ac70f847505a0d3194869540bc249e6
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <rschuetz17@gmail.com>
---
 pkgs/development/python-modules/pytest-order/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-order/default.nix b/pkgs/development/python-modules/pytest-order/default.nix
index e85c91bc0e00..b07be1178c63 100644
--- a/pkgs/development/python-modules/pytest-order/default.nix
+++ b/pkgs/development/python-modules/pytest-order/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage rec {
     sha256 = "0b7i8z6rywnkb3skyg8bnfqgkjrwvkn64b4q07wfl1q7x65ksd26";
   };
 
-  checkPhase = false;
-
   propagatedBuildInputs = [ pytest ];
 
   checkInputs = [
