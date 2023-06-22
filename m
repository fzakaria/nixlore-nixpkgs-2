From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] lib/sources: remove unused let bindings
Date: Thu, 22 Jun 2023 23:01:18 +0000
Message-ID: <239259.patch.77f54a96310d@nixpkgs.nixlore.dev>
In-Reply-To: <239259@nixpkgs.nixlore.dev>
References: <239259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239259/commits/77f54a96310d0dbb14de3b4081e8521750438f6f
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/sources.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/lib/sources.nix b/lib/sources.nix
index d990777c6fcc..8b7cd5c84f62 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -5,22 +5,16 @@
 let
   inherit (builtins)
     match
-    readDir
     split
     storeDir
-    tryEval
     ;
   inherit (lib)
     boolToString
     filter
-    getAttr
     isString
-    pathExists
     readFile
     ;
   inherit (lib.filesystem)
-    pathType
-    pathIsDirectory
     pathIsRegularFile
     ;
 
