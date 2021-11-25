From: "Mathieu Westphal" <mathieu.westphal@kitware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Updating F3D URLs for F3D migration
Date: Thu, 25 Nov 2021 08:16:47 +0000
Message-ID: <147341.patch.29adfbfdd46e@nixpkgs.nixlore.dev>
In-Reply-To: <147341@nixpkgs.nixlore.dev>
References: <147341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147341/commits/29adfbfdd46e2034e3d39a60be551c5fc679941a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a3cff8804fa4d11993d0054598f9cb36764446b8)
---
 pkgs/applications/graphics/f3d/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/f3d/default.nix b/pkgs/applications/graphics/f3d/default.nix
index bcf707bcced6..d2313313dfa3 100644
--- a/pkgs/applications/graphics/f3d/default.nix
+++ b/pkgs/applications/graphics/f3d/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Fast and minimalist 3D viewer using VTK";
-    homepage = "https://kitware.github.io/F3D";
+    homepage = "https://f3d-app.github.io/f3d";
     license = licenses.bsd3;
     maintainers = with maintainers; [ bcdarwin ];
     platforms = with platforms; unix;
