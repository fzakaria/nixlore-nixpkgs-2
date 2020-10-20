From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] lib/sources.nix: Prefer lib for readFile inherit
Date: Tue, 20 Oct 2020 11:56:58 +0000
Message-ID: <101139.patch.a4019a40b310@nixpkgs.nixlore.dev>
In-Reply-To: <101139@nixpkgs.nixlore.dev>
References: <101139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101139/commits/a4019a40b310912a5ba91c15cf5aa4a6a4a9376f
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/sources.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/sources.nix b/lib/sources.nix
index c7a3a9591528..702a0ef88921 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -6,7 +6,6 @@ let
     hasContext
     match
     readDir
-    readFile
     storeDir
     tryEval
     ;
@@ -15,6 +14,7 @@ let
     getAttr
     isString
     pathExists
+    readFile
     split
     ;
 in
