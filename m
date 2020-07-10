From: "Martin Milata" <martin@martinmilata.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samba: 4.11.9 -> 4.11.11
Date: Fri, 10 Jul 2020 10:38:10 +0000
Message-ID: <92844.patch.65881c6419cf@nixpkgs.nixlore.dev>
In-Reply-To: <92844@nixpkgs.nixlore.dev>
References: <92844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92844/commits/65881c6419cf1fcb0833d4585b279dfcd0494f5b
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes:
* https://nvd.nist.gov/vuln/detail/CVE-2020-10730
* https://nvd.nist.gov/vuln/detail/CVE-2020-10745
* https://nvd.nist.gov/vuln/detail/CVE-2020-10760
* https://nvd.nist.gov/vuln/detail/CVE-2020-14303

Changes:
* https://www.samba.org/samba/history/samba-4.11.10.html
* https://www.samba.org/samba/history/samba-4.11.11.html
---
 pkgs/servers/samba/4.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 77004870c825..035625acc4df 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -20,11 +20,11 @@ with lib;
 
 stdenv.mkDerivation rec {
   pname = "samba";
-  version = "4.11.9";
+  version = "4.11.11";
 
   src = fetchurl {
     url = "mirror://samba/pub/samba/stable/${pname}-${version}.tar.gz";
-    sha256 = "1k4dxjspl0xgabdl3nb3wyz714l3df89dj04bf1siwzk9hsyz35d";
+    sha256 = "0q7z0ykzrqk4pwjvg3cgx7qna09583wcz5abg2f2cd35jni0hzs5";
   };
 
   outputs = [ "out" "dev" "man" ];
