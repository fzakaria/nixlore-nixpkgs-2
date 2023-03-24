From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hplip: 3.22.6 -> 3.22.10
Date: Fri, 24 Mar 2023 16:19:38 +0000
Message-ID: <222910.patch.f81017a9d02a@nixpkgs.nixlore.dev>
In-Reply-To: <222910@nixpkgs.nixlore.dev>
References: <222910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222910/commits/f81017a9d02a8c6eb5cc1459bb15ef70d0ac01e9
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/hplip/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/drivers/hplip/default.nix b/pkgs/misc/drivers/hplip/default.nix
index 3b87a0ac12b1..3e802569ada4 100644
--- a/pkgs/misc/drivers/hplip/default.nix
+++ b/pkgs/misc/drivers/hplip/default.nix
@@ -14,16 +14,16 @@
 let
 
   pname = "hplip";
-  version = "3.22.6";
+  version = "3.22.10";
 
   src = fetchurl {
     url = "mirror://sourceforge/hplip/${pname}-${version}.tar.gz";
-    sha256 = "sha256-J+0NSS/rsLR8ZWI0gg085XOyT/W2Ljv0ssR/goaNa7Q=";
+    sha256 = "sha256-Uzw/L2tT5BY97U/YHR8RrmFioPZFG9XmKoOC0ME2ZiQ=";
   };
 
   plugin = fetchurl {
     url = "https://developers.hp.com/sites/default/files/${pname}-${version}-plugin.run";
-    sha256 = "sha256-MSQCPnSXVLrXS1nPIIvlUx0xshbyU0OlpfLOghZMgvs=";
+    sha256 = "sha256-u5ZI6gYmqbPPop4mA0jV1hfzKMVbZu2jRjhMBPR0Cx8=";
   };
 
   hplipState = substituteAll {
