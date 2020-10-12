From: "Pedro R. de Oliveira" <d.ol.rod@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fixing trailing whitespace
Date: Mon, 12 Oct 2020 22:59:27 +0000
Message-ID: <100367.patch.47552a4a3bdf@nixpkgs.nixlore.dev>
In-Reply-To: <100367@nixpkgs.nixlore.dev>
References: <100367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100367/commits/47552a4a3bdf1c1233556fb86b105c77fc3f13c0
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/upwork/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/upwork/default.nix b/pkgs/applications/misc/upwork/default.nix
index ae29ffe1679b..025ddd3725f0 100644
--- a/pkgs/applications/misc/upwork/default.nix
+++ b/pkgs/applications/misc/upwork/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   dontWrapGApps = true;
 
-  nativeBuildInputs = [ 
+  nativeBuildInputs = [
     dpkg
     wrapGAppsHook
     autoPatchelfHook
