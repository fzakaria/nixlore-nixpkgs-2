From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Update pkgs/applications/audio/mousai/default.nix
Date: Sun, 04 Apr 2021 19:42:45 +0000
Message-ID: <118498.patch.76b3ecdbceab@nixpkgs.nixlore.dev>
In-Reply-To: <118498@nixpkgs.nixlore.dev>
References: <118498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118498/commits/76b3ecdbceab70da1d1c542bbbbdd4433fd40bf7
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mousai/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/audio/mousai/default.nix b/pkgs/applications/audio/mousai/default.nix
index 884a739aa5fc..306f2ce1cb41 100644
--- a/pkgs/applications/audio/mousai/default.nix
+++ b/pkgs/applications/audio/mousai/default.nix
@@ -61,11 +61,6 @@ python3.pkgs.buildPythonApplication rec {
     wrapPythonPrograms
   '';
 
-  postPatch = ''
-    chmod +x build-aux/meson/postinstall.py
-    patchShebangs build-aux/meson/postinstall.py
-  '';
-
   meta = with lib; {
     description = "Simple application for identifying songs";
     homepage = "https://github.com/SeaDve/Mousai";
