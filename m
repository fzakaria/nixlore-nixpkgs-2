From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/23] lib/modules.nix: Restore old collectModules interface
Date: Mon, 24 Oct 2022 13:23:08 +0000
Message-ID: <197547.patch.439f6790bd6e@nixpkgs.nixlore.dev>
In-Reply-To: <197547@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547/commits/439f6790bd6e133c125935a8a2007227f671a360
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index cb8f5cd198e6..44155913e564 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1251,7 +1251,6 @@ let
     {
       inherit
         applyModuleArgsIfFunction
-        collectModules
         dischargeProperties
         evalOptionValue
         mergeModules
@@ -1259,6 +1258,7 @@ let
         pushDownProperties
         unifyModuleSyntax
         ;
+      collectModules = collectModules null;
     };
 
 in
