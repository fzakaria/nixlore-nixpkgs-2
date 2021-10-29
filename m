From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firebird-emu: 1.4 -> 1.5
Date: Fri, 29 Oct 2021 14:23:08 +0000
Message-ID: <143668.patch.cfade5b9bbe1@nixpkgs.nixlore.dev>
In-Reply-To: <143668@nixpkgs.nixlore.dev>
References: <143668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143668/commits/cfade5b9bbe186b8678527c32678f679f4832e79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/firebird-emu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/emulators/firebird-emu/default.nix b/pkgs/misc/emulators/firebird-emu/default.nix
index f2817bde85ce..8a759d005829 100644
--- a/pkgs/misc/emulators/firebird-emu/default.nix
+++ b/pkgs/misc/emulators/firebird-emu/default.nix
@@ -2,13 +2,13 @@
 
 mkDerivation rec {
   pname = "firebird-emu";
-  version = "1.4";
+  version = "1.5";
 
   src = fetchFromGitHub {
     owner = "nspire-emus";
     repo = "firebird";
     rev = "v${version}";
-    sha256 = "0pdca6bgnmzfgf5kp83as99y348gn4plzbxnqxjs61vp489baahq";
+    sha256 = "sha256-T62WB6msdB6/wIulqd/468JrCEiPGUrvtpjkZyo4wiA=";
     fetchSubmodules = true;
   };
 
