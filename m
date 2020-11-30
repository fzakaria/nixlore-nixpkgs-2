From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/graphics/mcomix3/default.nix
Date: Mon, 30 Nov 2020 13:00:09 +0000
Message-ID: <105450.patch.aee55259f9a4@nixpkgs.nixlore.dev>
In-Reply-To: <105450@nixpkgs.nixlore.dev>
References: <105450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105450/commits/aee55259f9a4faae39dcabf86c1e4e31e8b10e0a
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/graphics/mcomix3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/mcomix3/default.nix b/pkgs/applications/graphics/mcomix3/default.nix
index 50ce2c90eb67..24c80a6bd877 100644
--- a/pkgs/applications/graphics/mcomix3/default.nix
+++ b/pkgs/applications/graphics/mcomix3/default.nix
@@ -57,8 +57,8 @@ python3.pkgs.buildPythonApplication rec {
 
   postInstall = ''
     rmdir $libdir/mcomix/mcomix
+    mv man/mcomix.1 man/${pname}.1
     installManPage man/*
-    mv $out/share/man/man1/mcomix.1 $out/share/man/man1/${pname}.1
     cp -r mime/icons/* $out/share/icons/hicolor/
     cp mime/*.desktop $out/share/applications/
     cp mime/*.appdata.xml $out/share/metainfo/
