From: "Eduardo Quiros" <eduardo@eduardoquiros.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_signal-desktop:_6.7.0_=E2=86=92_6.9.0,_signal-deskt?= =?utf-8?q?op-beta:_6.8.0-beta.1_=E2=86=92_6.10.0-beta.1?=
Date: Thu, 16 Mar 2023 20:50:32 +0000
Message-ID: <221541.patch.526d6e034fe9@nixpkgs.nixlore.dev>
In-Reply-To: <221541@nixpkgs.nixlore.dev>
References: <221541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221541/commits/526d6e034fe97f259fcf407af900bce06cf365a4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e09b49e6715edadc53aeaec3a3da36ff709d5b03)
---
 .../instant-messengers/signal-desktop/default.nix         | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
index 22d071838869..9fda9d0ec485 100644
--- a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
@@ -1,12 +1,12 @@
 { callPackage }: builtins.mapAttrs (pname: attrs: callPackage ./generic.nix (attrs // { inherit pname; })) {
   signal-desktop = {
     dir = "Signal";
-    version = "6.7.0";
-    hash = "sha256-njiVPTkzYdt7QZcpohXUI3hj/o+fO4/O0ZlQrq2oP6Y=";
+    version = "6.9.0";
+    hash = "sha256-VgEGFt8LvVpIWiqFyYiTXUavYY0YmnJ+CxrNhPP0hCg=";
   };
   signal-desktop-beta = {
     dir = "Signal Beta";
-    version = "6.8.0-beta.1";
-    hash = "sha256-akQmGxDW6SBQCRLU6TgfODP8ZjEPsvaBvrkdd+6DqKs=";
+    version = "6.10.0-beta.1";
+    hash = "sha256-A8jpYDWiCCBadRDzmNVxzucKPomgXlqdyeGiYp+1Byo=";
   };
 }
