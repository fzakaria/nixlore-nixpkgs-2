From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] mousai: init at 0.3.1
Date: Sat, 24 Apr 2021 11:25:37 +0000
Message-ID: <120515.patch.bb0319ac53fd@nixpkgs.nixlore.dev>
In-Reply-To: <120515@nixpkgs.nixlore.dev>
References: <120515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120515/commits/bb0319ac53fd0f50b109ac0bb601e27273fa99e6
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mousai/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/audio/mousai/default.nix b/pkgs/applications/audio/mousai/default.nix
index 98d3a3bacac7..d632338bfbd8 100644
--- a/pkgs/applications/audio/mousai/default.nix
+++ b/pkgs/applications/audio/mousai/default.nix
@@ -14,14 +14,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "mousai";
-  version = "0.2.0";
+  version = "0.3.1";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "SeaDve";
     repo = "Mousai";
     rev = "v${version}";
-    sha256 = "10g3wj9yy15yzyfa1l96i97i3k6blm064p49hn7hp001cmc3w045";
+    sha256 = "0x57dci0prhlj79h74yh79cazn48rn0bckz5j3z4njk4fwc3fvfx";
   };
 
   postPatch = ''
@@ -65,10 +65,6 @@ python3.pkgs.buildPythonApplication rec {
     "\${gappsWrapperArgs[@]}"
   ];
 
-  preFixup = ''
-    wrapPythonPrograms
-  '';
-
   meta = with lib; {
     description = "Simple application for identifying songs";
     homepage = "https://github.com/SeaDve/Mousai";
