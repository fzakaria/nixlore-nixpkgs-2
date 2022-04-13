From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] roccat-tools: Remove unnecessary runtimeDeps attribute
Date: Wed, 13 Apr 2022 09:34:46 +0000
Message-ID: <168463.patch.b713dce20128@nixpkgs.nixlore.dev>
In-Reply-To: <168463@nixpkgs.nixlore.dev>
References: <168463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168463/commits/b713dce201288d7d02d33eb668ced34883d749cd
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/roccat-tools/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/roccat-tools/default.nix b/pkgs/os-specific/linux/roccat-tools/default.nix
index 5381dda8e752..270165e83d24 100644
--- a/pkgs/os-specific/linux/roccat-tools/default.nix
+++ b/pkgs/os-specific/linux/roccat-tools/default.nix
@@ -28,7 +28,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake pkg-config gettext ];
   buildInputs = [ dbus dbus-glib libgaminggear libgudev lua ];
-  runtimeDeps = [ coreutils kmod ];
 
   cmakeFlags = [
     "-DUDEVDIR=\${out}/lib/udev/rules.d"
