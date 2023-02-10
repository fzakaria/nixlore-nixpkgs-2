From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rivercarro: mark broken on aarch64-linux
Date: Fri, 10 Feb 2023 20:04:15 +0000
Message-ID: <215719.patch.1929e29f01f5@nixpkgs.nixlore.dev>
In-Reply-To: <215719@nixpkgs.nixlore.dev>
References: <215719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215719/commits/1929e29f01f567750df386251b0859119881fd46
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rivercarro/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/rivercarro/default.nix b/pkgs/applications/misc/rivercarro/default.nix
index ed7fe67ca6f1..9ce112e40885 100644
--- a/pkgs/applications/misc/rivercarro/default.nix
+++ b/pkgs/applications/misc/rivercarro/default.nix
@@ -48,6 +48,7 @@ stdenv.mkDerivation rec {
     description = "A layout generator for river Wayland compositor, fork of rivertile";
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
+    broken = stdenv.isAarch64;
     maintainers = with maintainers; [ kraem ];
   };
 }
