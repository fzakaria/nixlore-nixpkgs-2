From: "Erika Kuykendall" <erika.kuykendall@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labwc: 0.3.0 -> 0.4.0
Date: Thu, 27 Jan 2022 22:07:50 +0000
Message-ID: <157063.patch.06ab0a091201@nixpkgs.nixlore.dev>
In-Reply-To: <157063@nixpkgs.nixlore.dev>
References: <157063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157063/commits/06ab0a09120148e5a9b34cda7b734348bafe8bef
X-GitHub-Login: ErikaKuykendall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/labwc/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/window-managers/labwc/default.nix b/pkgs/applications/window-managers/labwc/default.nix
index 3bbe08164641..fec33ad4efde 100644
--- a/pkgs/applications/window-managers/labwc/default.nix
+++ b/pkgs/applications/window-managers/labwc/default.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation rec {
   pname = "labwc";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
-    owner = "johanmalm";
+    owner = "labwc";
     repo = pname;
     rev = version;
-    sha256 = "sha256-v8LGiQG/n1IXeVMPWyiP9MgZzZLW78JftvxnRVTswaM=";
+    sha256 = "18vdmchkn7krm7c25cp80ispfc3gcg3559y8pdwyni6l3q6xbn1v";
   };
 
   nativeBuildInputs = [
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
   mesonFlags = [ "-Dxwayland=enabled" ];
 
   meta = with lib; {
-    homepage = "https://github.com/johanmalm/labwc";
+    homepage = "https://github.com/labwc/labwc";
     description = "Openbox alternative for Wayland";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ AndersonTorres ];
