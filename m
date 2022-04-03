From: "J XD" <xdjiaxd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] remove whitespace
Date: Sun, 03 Apr 2022 11:26:03 +0000
Message-ID: <167023.patch.e420804ed7e2@nixpkgs.nixlore.dev>
In-Reply-To: <167023@nixpkgs.nixlore.dev>
References: <167023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167023/commits/e420804ed7e2328806a672edfdf44e1d7bb4a240
X-GitHub-Login: podocarp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/sioyek/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/sioyek/default.nix b/pkgs/applications/misc/sioyek/default.nix
index 76ef7bebbd56..7ffb24cb4193 100644
--- a/pkgs/applications/misc/sioyek/default.nix
+++ b/pkgs/applications/misc/sioyek/default.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
       --replace "-lmupdf-threads" "-lfreetype -lgumbo -ljbig2dec -lopenjp2 -ljpeg"
     substituteInPlace pdf_viewer/main.cpp \
       --replace "/usr/share/sioyek" "$out/share" \
-      --replace "/etc/sioyek" "$out/etc" 
+      --replace "/etc/sioyek" "$out/etc"
   '';
 
   qmakeFlags = "DEFINES+=\"LINUX_STANDARD_PATHS\" pdf_viewer_build_config.pro";
