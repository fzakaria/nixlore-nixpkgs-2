From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samba: 4.12.14 -> 4.12.15
Date: Thu, 27 May 2021 20:11:01 +0000
Message-ID: <124695.patch.89dff7edbe8c@nixpkgs.nixlore.dev>
In-Reply-To: <124695@nixpkgs.nixlore.dev>
References: <124695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124695/commits/89dff7edbe8c1b2722a06abf16b4dd7674d33048
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://www.samba.org/samba/security/CVE-2021-20254.html
---
 pkgs/servers/samba/4.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 1c7e1281fd75..9cc2b8ab20a7 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -42,11 +42,11 @@ with stdenv.lib;
 
 stdenv.mkDerivation rec {
   pname = "samba";
-  version = "4.12.14";
+  version = "4.12.15";
 
   src = fetchurl {
     url = "mirror://samba/pub/samba/stable/${pname}-${version}.tar.gz";
-    sha256 = "1009hs6nvmvcny3cvjaggx41fc65v95q404y0k7flpinwas8q3s4";
+    sha256 = "0ixvzq6i90a4hhj0x2ycb3qs3gim2p84y4k347v7dq665whr95pj";
   };
 
   outputs = [ "out" "dev" "man" ];
