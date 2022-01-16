From: "Ryan Lahfa" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] PR: address suggestion (2)
Date: Sun, 16 Jan 2022 22:35:14 +0000
Message-ID: <155273.patch.8d06f4a651fe@nixpkgs.nixlore.dev>
In-Reply-To: <155273@nixpkgs.nixlore.dev>
References: <155273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155273/commits/8d06f4a651fe1b8fffaaaab920e87a8649e99ea7
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/networking/ripe-atlas-tools/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/tools/networking/ripe-atlas-tools/default.nix b/pkgs/tools/networking/ripe-atlas-tools/default.nix
index 3483388f1086..35213a0ac064 100644
--- a/pkgs/tools/networking/ripe-atlas-tools/default.nix
+++ b/pkgs/tools/networking/ripe-atlas-tools/default.nix
@@ -25,12 +25,9 @@ python3.pkgs.buildPythonApplication rec {
   propagatedBuildInputs = with python3.pkgs; [
     ripe-atlas-cousteau
     ripe-atlas-sagan
-
     ujson
-
     sphinx
     sphinx_rtd_theme
-
     ipy
     python-dateutil
     requests
