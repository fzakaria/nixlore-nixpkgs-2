From: "Kanashimia" <chad@redpilled.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] lowdown-0-9: 0.9.0 -> 0.9.2
Date: Thu, 28 Oct 2021 13:37:40 +0000
Message-ID: <143381.patch.6aa64a11372c@nixpkgs.nixlore.dev>
In-Reply-To: <143381@nixpkgs.nixlore.dev>
References: <143381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143381/commits/6aa64a11372c6ad9ae3ed559baa1aecbb73038cb
X-GitHub-Login: ZJvandeWeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/lowdown/0.9.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/typesetting/lowdown/0.9.x.nix b/pkgs/tools/typesetting/lowdown/0.9.x.nix
index 1e1b4aad1819..41c35b9528f0 100644
--- a/pkgs/tools/typesetting/lowdown/0.9.x.nix
+++ b/pkgs/tools/typesetting/lowdown/0.9.x.nix
@@ -4,9 +4,9 @@
 }:
 
 lowdown.overrideAttrs (_: rec {
-  version = "0.9.0";
+  version = "0.9.2";
   src = fetchurl {
     url = "https://kristaps.bsd.lv/lowdown/snapshots/lowdown-${version}.tar.gz";
-    sha512 = "0v3l70c9mal67i369bk3q67qyn07kmclybcd5lj5ibdrrccq1jzsxn2sy39ziy77in7cygcb1lgf9vzacx9rscw94i6259fy0dpnf0h";
+    sha512 = "2dnjyx3q46n7v1wl46vfgs9rhb3kvhijsd3ydq6amdf6vlf4mf1zsiakd5iycdh0i799zq61yspsibc87mcrs8l289lnwl955avs068";
   };
 })
