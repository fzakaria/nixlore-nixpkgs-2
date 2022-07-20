From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.pythonix: remove myself as maintainer
Date: Wed, 20 Jul 2022 18:55:04 +0000
Message-ID: <182240.patch.b90f389c1047@nixpkgs.nixlore.dev>
In-Reply-To: <182240@nixpkgs.nixlore.dev>
References: <182240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182240/commits/b90f389c10474c76003e53b47c6f568eb124fa47
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pythonix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pythonix/default.nix b/pkgs/development/python-modules/pythonix/default.nix
index 9261ab2a8f23..9059e3b424ef 100644
--- a/pkgs/development/python-modules/pythonix/default.nix
+++ b/pkgs/development/python-modules/pythonix/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage rec {
     description = ''
        Eval nix code from python.
     '';
-    maintainers = [ maintainers.mic92 ];
+    maintainers = [ ];
     license = licenses.mit;
   };
 }
