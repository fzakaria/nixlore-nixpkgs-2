From: "MoritzBoehme" <mr.x@moritzboeh.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] synology-drive: fixes missing mkDerivation
Date: Sun, 17 Oct 2021 11:20:58 +0000
Message-ID: <141977.patch.fbe969c6c246@nixpkgs.nixlore.dev>
In-Reply-To: <141977@nixpkgs.nixlore.dev>
References: <141977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141977/commits/fbe969c6c24612b8a5199cd49cce2adf5a714e62
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/synology-drive/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/synology-drive/default.nix b/pkgs/applications/networking/synology-drive/default.nix
index 4039e9f9d1ae..20b0f1168cb3 100644
--- a/pkgs/applications/networking/synology-drive/default.nix
+++ b/pkgs/applications/networking/synology-drive/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchurl, autoPatchelfHook, dpkg, glibc, gnome }:
+{ lib, mkDerivation, fetchurl, autoPatchelfHook, dpkg, glibc, gnome }:
 
 mkDerivation rec {
   pname = "synology-drive";
