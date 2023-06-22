From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] lib/modules: remove unused let bindings
Date: Thu, 22 Jun 2023 23:01:17 +0000
Message-ID: <239259.patch.48b53ad48a3e@nixpkgs.nixlore.dev>
In-Reply-To: <239259@nixpkgs.nixlore.dev>
References: <239259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239259/commits/48b53ad48a3e8acc5ecabbdec91ffda89d415047
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 9dcdb12bdcb1..6acd59aaf545 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -21,7 +21,6 @@ let
     isBool
     isFunction
     isList
-    isPath
     isString
     length
     mapAttrs
