From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/jupyter_server/default.nix
Date: Thu, 14 Jul 2022 02:49:39 +0000
Message-ID: <181426.patch.c7fe2815f658@nixpkgs.nixlore.dev>
In-Reply-To: <181426@nixpkgs.nixlore.dev>
References: <181426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181426/commits/c7fe2815f658f5432df00c91401ac4df17bdf3b0
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupyter_server/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/jupyter_server/default.nix b/pkgs/development/python-modules/jupyter_server/default.nix
index dfa2fceb7cd7..96dc7e82bcab 100644
--- a/pkgs/development/python-modules/jupyter_server/default.nix
+++ b/pkgs/development/python-modules/jupyter_server/default.nix
@@ -77,7 +77,7 @@ buildPythonPackage rec {
   ] ++ lib.optionals stdenv.isDarwin [
     # attempts to use trashcan, build env doesn't allow this
     "test_delete"
-    # server returns wrong status code
+    # test is presumable broken in sandbox
     "test_authorized_requests"
   ];
 
