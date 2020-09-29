From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iptraf: mark as broken
Date: Tue, 29 Sep 2020 10:56:43 +0000
Message-ID: <99089.patch.452c4d45fadd@nixpkgs.nixlore.dev>
In-Reply-To: <99089@nixpkgs.nixlore.dev>
References: <99089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99089/commits/452c4d45fadd2acdc3fdeb5733294bd72f891dc1
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5b65d3e7bc5024f85d479f0d8fe2c8cdbf6f0c88)
---
 pkgs/applications/networking/iptraf/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/iptraf/default.nix b/pkgs/applications/networking/iptraf/default.nix
index 83d9a019e48b..e57c8bbae0fe 100644
--- a/pkgs/applications/networking/iptraf/default.nix
+++ b/pkgs/applications/networking/iptraf/default.nix
@@ -28,5 +28,6 @@ stdenv.mkDerivation {
     license = stdenv.lib.licenses.gpl2Plus;
     description = "Console-based network statistics utility for Linux";
     platforms = stdenv.lib.platforms.linux;
+    broken = true; # required isdn headers have been removed from the linux kernel
   };
 }
