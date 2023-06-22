From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] lib/filesystem: remove unused let bindings
Date: Thu, 22 Jun 2023 23:01:15 +0000
Message-ID: <239259.patch.12d432648924@nixpkgs.nixlore.dev>
In-Reply-To: <239259@nixpkgs.nixlore.dev>
References: <239259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239259/commits/12d432648924891a2fa4f73ed8c7a78ec710ef6c
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/filesystem.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index 4860d4d02a77..f5bb8e9b5950 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -9,10 +9,6 @@ let
     pathExists
     ;
 
-  inherit (lib.strings)
-    hasPrefix
-    ;
-
   inherit (lib.filesystem)
     pathType
     ;
