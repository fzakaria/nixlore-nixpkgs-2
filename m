From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] olive-editor: mark broken for x86_64
Date: Mon, 30 May 2022 20:42:18 +0000
Message-ID: <175520.patch.e3a1b8c0b1ff@nixpkgs.nixlore.dev>
In-Reply-To: <175520@nixpkgs.nixlore.dev>
References: <175520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175520/commits/e3a1b8c0b1ffe7b8231aaf338694a4781624bc2f
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/olive-editor/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/olive-editor/default.nix b/pkgs/applications/video/olive-editor/default.nix
index c63011eebc00..10b7ea86f8b4 100644
--- a/pkgs/applications/video/olive-editor/default.nix
+++ b/pkgs/applications/video/olive-editor/default.nix
@@ -28,6 +28,7 @@ mkDerivation rec {
   ] ++ lib.optional stdenv.isDarwin CoreFoundation;
 
   meta = with lib; {
+    broken = stdenv.isx86_64;
     description = "Professional open-source NLE video editor";
     homepage = "https://www.olivevideoeditor.org/";
     downloadPage = "https://www.olivevideoeditor.org/download.php";
