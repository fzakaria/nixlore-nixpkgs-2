From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flaci: enable structuredAttrs
Date: Sun, 13 Dec 2026 10:42:22 +0000
Message-ID: <601790.patch.ce598ed309d3@nixpkgs.nixlore.dev>
In-Reply-To: <601790@nixpkgs.nixlore.dev>
References: <601790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601790/commits/ce598ed309d3d5dd78144552636de245a4c521de
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flaci/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fl/flaci/package.nix b/pkgs/by-name/fl/flaci/package.nix
index 7929a72be13a..dfefdd71a1db 100644
--- a/pkgs/by-name/fl/flaci/package.nix
+++ b/pkgs/by-name/fl/flaci/package.nix
@@ -26,6 +26,8 @@ buildNpmPackage {
   nativeBuildInputs = [
     makeWrapper
   ];
+  __structuredAttrs = true;
+
   dontNpmBuild = true;
 
   installPhase = ''
