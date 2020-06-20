From: "Alberto Berti" <alberto@metapensiero.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] Add missing pkgs parameter
Date: Sat, 20 Jun 2020 11:11:41 +0000
Message-ID: <91160.patch.b84f46f208d2@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/b84f46f208d215f429fa9884db1753148bb36c1c
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lenovo/thinkpad/x1/6th-gen/QHD/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lenovo/thinkpad/x1/6th-gen/QHD/default.nix b/lenovo/thinkpad/x1/6th-gen/QHD/default.nix
index 599e1e5f2d94..0b8555fbfb08 100644
--- a/lenovo/thinkpad/x1/6th-gen/QHD/default.nix
+++ b/lenovo/thinkpad/x1/6th-gen/QHD/default.nix
@@ -1,5 +1,5 @@
 # X1 6th generation with a QHD (2560x1440px) display
-{ config, lib, ... }:
+{ config, lib, pkgs, ... }:
 
 {
   imports = [
