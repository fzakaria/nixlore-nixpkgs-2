From: "Laszlo Gombos" <laszlo.gombos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dracut: fix homepage
Date: Fri, 27 Jan 2023 04:31:37 +0000
Message-ID: <212895.patch.6cb088fa6861@nixpkgs.nixlore.dev>
In-Reply-To: <212895@nixpkgs.nixlore.dev>
References: <212895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212895/commits/6cb088fa686193ff3edd09414999110a147b20a3
X-GitHub-Login: LaszloGombos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/dracut/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/dracut/default.nix b/pkgs/os-specific/linux/dracut/default.nix
index 2b483e2c7c76..583bd4115ac5 100644
--- a/pkgs/os-specific/linux/dracut/default.nix
+++ b/pkgs/os-specific/linux/dracut/default.nix
@@ -119,7 +119,7 @@ stdenv.mkDerivation rec {
   passthru.updateScript = gitUpdater { };
 
   meta = with lib; {
-    homepage = "https://dracut.wiki.kernel.org";
+    homepage = "https://github.com/dracutdevs/dracut/wiki";
     description = "An event driven initramfs infrastructure";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ lilyinstarlight ];
