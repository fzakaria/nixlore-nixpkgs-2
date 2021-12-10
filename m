From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] galene: 0.3.5 -> 0.4.2
Date: Fri, 10 Dec 2021 20:33:37 +0000
Message-ID: <150125.patch.fae1ef6251a6@nixpkgs.nixlore.dev>
In-Reply-To: <150125@nixpkgs.nixlore.dev>
References: <150125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150125/commits/fae1ef6251a6aa570ffd5b871b61b285083f1a1a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/galene/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/web-apps/galene/default.nix b/pkgs/servers/web-apps/galene/default.nix
index 0ae5523c35a3..4471c43e75a7 100644
--- a/pkgs/servers/web-apps/galene/default.nix
+++ b/pkgs/servers/web-apps/galene/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "galene";
-  version = "0.3.5";
+  version = "0.4.2";
 
   src = fetchFromGitHub {
     owner = "jech";
     repo = "galene";
     rev = "galene-${version}";
-    sha256 = "sha256-CqwxHLXhiBYPS+93/MycS2IR//31puhI+oSpMS/jR1s=";
+    sha256 = "sha256-J4a2uBjwVmHlvliqyRZo1LOvEvhU32IXb8Z38x+kQ6E=";
   };
 
-  vendorSha256 = "sha256-Vm7tTTQJyZZVbORl5ziy4GJ34kHh5dh0ojX/ZuTpshA=";
+  vendorSha256 = "sha256-VxoPScXHV6x6GdtyKnC3W/CoAHSJSuyJJdfzXSpkPAA=";
 
   outputs = [ "out" "static" ];
 
