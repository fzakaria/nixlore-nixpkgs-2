From: "Jean-Paul Calderone" <exarkun@twistedmatrix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix the text of the warning
Date: Fri, 28 Apr 2023 20:49:53 +0000
Message-ID: <228791.patch.33e23f156ac7@nixpkgs.nixlore.dev>
In-Reply-To: <228791@nixpkgs.nixlore.dev>
References: <228791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228791/commits/33e23f156ac7ee4f5aae9a629bc9262547ffec7e
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Frederik Rietdijk <freddyrietdijk@fridh.nl>
---
 pkgs/development/interpreters/python/python-packages-base.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index e8ea6a84d497..b281674f299c 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -55,7 +55,7 @@ let
     in
       lib.warnIfNot
         isDrv
-        "Calling hasPythonModule with a ${builtins.typeOf drv} instead of a deprecation is deprecated"
+        "Calling hasPythonModule with a ${builtins.typeOf drv} instead of a derivation is not supported"
         result;
 
   # Get list of required Python modules given a list of derivations.
