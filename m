From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Wed, 04 May 2022 17:43:59 +0000
Message-ID: <171558.patch.4aca8f66af5e@nixpkgs.nixlore.dev>
In-Reply-To: <171558@nixpkgs.nixlore.dev>
References: <171558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171558/commits/4aca8f66af5ec328d7d6b0d261fb899539e17cd3
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/validobj/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/validobj/default.nix b/pkgs/development/python-modules/validobj/default.nix
index 767f573ace16..2cf21522d4b3 100644
--- a/pkgs/development/python-modules/validobj/default.nix
+++ b/pkgs/development/python-modules/validobj/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     sha256 = "430b0b56931a2cebdb857a9fe9da2467c06a3b4db37b728e7f1a8706e8887705";
   };
 
-  buildInputs = [ flit ];
+  nativeBuildInputs = [ flit ];
 
   checkInputs = [ hypothesis pytestCheckHook ];
 
