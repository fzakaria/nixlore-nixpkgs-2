From: "Thomas Tuegel" <thomas.tuegel@runtimeverification.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/59] google-musicmanager: pin to qt514
Date: Sat, 05 Sep 2020 16:50:53 +0000
Message-ID: <97242.patch.8a216e785c86@nixpkgs.nixlore.dev>
In-Reply-To: <97242@nixpkgs.nixlore.dev>
References: <97242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97242/commits/8a216e785c86330ef83e39098e0301357d227bf5
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 29e8a7685b23..0f979eccd363 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20410,7 +20410,7 @@ in
   inherit (ocamlPackages) google-drive-ocamlfuse;
 
   google-musicmanager = callPackage ../applications/audio/google-musicmanager {
-    inherit (qt5) qtbase qtwebkit;
+    inherit (qt514) qtbase qtwebkit;
     # Downgrade to 1.34 to get libidn.so.11
     libidn = (libidn.overrideAttrs (oldAttrs: {
       src = fetchurl {
