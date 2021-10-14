From: "Alex Winter" <git@alexwinter.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ventoy-bin: 1.0.54 -> 1.0.56
Date: Thu, 14 Oct 2021 09:29:47 +0000
Message-ID: <141616.patch.a5a890e252f2@nixpkgs.nixlore.dev>
In-Reply-To: <141616@nixpkgs.nixlore.dev>
References: <141616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141616/commits/a5a890e252f211c078457100747148e9824019c2
X-GitHub-Login: lxwntr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/cd-dvd/ventoy-bin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/cd-dvd/ventoy-bin/default.nix b/pkgs/tools/cd-dvd/ventoy-bin/default.nix
index 0bd8fbd04f34..b5f33f7a6585 100644
--- a/pkgs/tools/cd-dvd/ventoy-bin/default.nix
+++ b/pkgs/tools/cd-dvd/ventoy-bin/default.nix
@@ -16,7 +16,7 @@ defaultGuiType = if withGtk3 then "gtk3"
                  else "";
 in stdenv.mkDerivation rec {
   pname = "ventoy-bin";
-  version = "1.0.54";
+  version = "1.0.56";
 
   nativeBuildInputs = [ autoPatchelfHook makeWrapper ]
     ++ lib.optional withQt5 qt5.wrapQtAppsHook;
@@ -26,7 +26,7 @@ in stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/ventoy/Ventoy/releases/download/v${version}/ventoy-${version}-linux.tar.gz";
-    sha256 = "8304e7833b53e94c3989c57fcf4de16feab3e92cf6947485c92ab5e5aad5aaba";
+    sha256 = "da53d51e653092a170c11dd560e0ad6fb27c497dd77ad0ba483c32935c069dea";
   };
   patches = [
     (fetchpatch {
