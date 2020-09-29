From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iptraf: mark as broken
Date: Tue, 29 Sep 2020 10:54:10 +0000
Message-ID: <99087.patch.376ee6dbcdbc@nixpkgs.nixlore.dev>
In-Reply-To: <99087@nixpkgs.nixlore.dev>
References: <99087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99087/commits/376ee6dbcdbc26e3b6aa64fd18f18566969d5b1d
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
