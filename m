From: "PedroRegisPOAR" <pedroalencarregis@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu: add meta.mainProgram
Date: Tue, 04 Jan 2022 02:46:23 +0000
Message-ID: <153425.patch.80b3160c2197@nixpkgs.nixlore.dev>
In-Reply-To: <153425@nixpkgs.nixlore.dev>
References: <153425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153425/commits/80b3160c21977e627ae99f0c87404cdcd85646ad
X-GitHub-Login: PedroRegisPOAR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/qemu/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 2955b2272980..059057bc497b 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -283,6 +283,7 @@ stdenv.mkDerivation rec {
     homepage = "http://www.qemu.org/";
     description = "A generic and open source machine emulator and virtualizer";
     license = licenses.gpl2Plus;
+    mainProgram = "qemu-kvm";
     maintainers = with maintainers; [ eelco qyliss ];
     platforms = platforms.unix;
   };
