From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] prayer: mark broken
Date: Mon, 30 May 2022 20:41:22 +0000
Message-ID: <175520.patch.ec5081b50556@nixpkgs.nixlore.dev>
In-Reply-To: <175520@nixpkgs.nixlore.dev>
References: <175520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175520/commits/ec5081b5055699a8f8f86ae9fa312155971957f1
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/prayer/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/prayer/default.nix b/pkgs/servers/prayer/default.nix
index c335358b6dd1..6f047ea987b0 100644
--- a/pkgs/servers/prayer/default.nix
+++ b/pkgs/servers/prayer/default.nix
@@ -48,6 +48,7 @@ stdenv.mkDerivation rec {
   NIX_LDFLAGS = "-lpam";
 
   meta = {
+    broken = true;
     homepage = "http://www-uxsup.csx.cam.ac.uk/~dpc22/prayer/";
     description = "Yet another Webmail interface for IMAP servers on Unix systems written in C";
     license = lib.licenses.gpl2Plus;
