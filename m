From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] [wip] qmk_firmware: mark as broken
Date: Sun, 17 Jan 2021 15:28:11 +0000
Message-ID: <109639.patch.5ebe12934d44@nixpkgs.nixlore.dev>
In-Reply-To: <109639@nixpkgs.nixlore.dev>
References: <109639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109639/commits/5ebe12934d44d8cc974f204c3c542c2b9e8dea07
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/qmk/firmware.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/misc/qmk/firmware.nix b/pkgs/development/misc/qmk/firmware.nix
index 1c7c7e875c08..e9adba45258e 100644
--- a/pkgs/development/misc/qmk/firmware.nix
+++ b/pkgs/development/misc/qmk/firmware.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     owner = "qmk";
     repo = pname;
     rev = version;
-    sha256 = "E/oe5u6F9pxvavRLlrXmr9kCc6pSdSmQgtg4a3wbIuA=";
+    hash = "sha256-E/oe5u6F9pxvavRLlrXmr9kCc6pSdSmQgtg4a3wbIuA=";
     fetchSubmodules = true;
   };
 
@@ -62,5 +62,6 @@ stdenv.mkDerivation rec {
     '';
     license = with licenses; gpl2Plus;
     maintainers = with maintainers; [ AndersonTorres ];
+    broken = true;
   };
 }
