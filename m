From: "Will Young" <lost.networking@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] fix merge
Date: Tue, 10 May 2022 19:45:57 +0000
Message-ID: <172376.patch.06e58c71c97c@nixpkgs.nixlore.dev>
In-Reply-To: <172376@nixpkgs.nixlore.dev>
References: <172376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172376/commits/06e58c71c97cda76fdb6d10f190c2a286920dd14
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/spidermonkey/91.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/interpreters/spidermonkey/91.nix b/pkgs/development/interpreters/spidermonkey/91.nix
index 5ab0cb79b45a..cddf331a30c0 100644
--- a/pkgs/development/interpreters/spidermonkey/91.nix
+++ b/pkgs/development/interpreters/spidermonkey/91.nix
@@ -45,16 +45,7 @@ stdenv.mkDerivation rec {
     rustc.llvmPackages.llvm # for llvm-objdump
     which
     zip
-<<<<<<< HEAD
-  ];
-=======
-    m4
-<<<<<<< HEAD
-  ] ++ lib.optionals stdenv.isDarwin [ xcbuildHook ];
->>>>>>> a199edf1da3 (xcbuild needed on darwin)
-=======
   ] ++ lib.optionals stdenv.isDarwin [ xcbuildHook libobjc ];
->>>>>>> c29bd5ea4b3 (add libobjc)
 
   buildInputs = [
     icu
