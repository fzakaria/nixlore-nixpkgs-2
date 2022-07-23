From: =?utf-8?q?Yannik_R=C3=B6del?= <hey@yannik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] winbox: 3.35 -> 3.37
Date: Sat, 23 Jul 2022 07:11:33 +0000
Message-ID: <182546.patch.7d9ba084b9ea@nixpkgs.nixlore.dev>
In-Reply-To: <182546@nixpkgs.nixlore.dev>
References: <182546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182546/commits/7d9ba084b9ea7910bdeb64ba282e5e138171f1e0
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/winbox/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/admin/winbox/default.nix b/pkgs/tools/admin/winbox/default.nix
index 24f28dbd2714..27e41c030245 100644
--- a/pkgs/tools/admin/winbox/default.nix
+++ b/pkgs/tools/admin/winbox/default.nix
@@ -14,15 +14,15 @@ let
   inherit (lib) last splitString;
 
   pname = "winbox";
-  version = "3.35";
+  version = "3.37";
   name = "${pname}-${version}";
 
   executable = fetchurl (if use64 then {
-    url = "https://download.mikrotik.com/winbox/${version}/${pname}64.exe";
-    sha256 = "0jigjs4paci6h897hl1046ks5f812jfb2ihnp78lbah0294shjnj";
+    url = "https://download.mikrotik.com/winbox/${version}/winbox64.exe";
+    sha256 = "0fbl0i5ga9afg8mklm9xqidcr388sca00slj401npwh9b3j9drmb";
   } else {
-    url = "https://download.mikrotik.com/winbox/${version}/${pname}.exe";
-    sha256 = "1a3cjhvh2z4n767aqqkv3a7wlda34ssgx9acigdcszgvbksbav1f";
+    url = "https://download.mikrotik.com/winbox/${version}/winbox.exe";
+    sha256 = "1zla30bc755x5gfv9ff1bgjvpsjmg2d7jsjxnwwy679fry4n4cwl";
   });
   # This is from the winbox AUR package:
   # https://aur.archlinux.org/cgit/aur.git/tree/winbox64?h=winbox64&id=8edd93792af84e87592e8645ca09e9795931e60e
