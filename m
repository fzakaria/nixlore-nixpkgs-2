From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/office/todofi.sh/default.nix
Date: Tue, 13 Apr 2021 13:40:54 +0000
Message-ID: <119334.patch.599e88c994a0@nixpkgs.nixlore.dev>
In-Reply-To: <119334@nixpkgs.nixlore.dev>
References: <119334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119334/commits/599e88c994a0f0f455e4893b277104a31a1d3f25
X-GitHub-Login: ewok-old
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/todofi.sh/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/office/todofi.sh/default.nix b/pkgs/applications/office/todofi.sh/default.nix
index 35b13372eb3d..afdbceb3417e 100644
--- a/pkgs/applications/office/todofi.sh/default.nix
+++ b/pkgs/applications/office/todofi.sh/default.nix
@@ -29,8 +29,7 @@ stdenv.mkDerivation rec {
 
   postFixup = ''
     patchShebangs $out/bin
-    wrapProgram $out/bin/todofi.sh --prefix PATH : "${lib.makeBinPath [ coreutils gawk gnugrep gnused rofi todo-txt-cli ];
-}"
+    wrapProgram $out/bin/todofi.sh --prefix PATH : "${lib.makeBinPath [ coreutils gawk gnugrep gnused rofi todo-txt-cli ]}"
   '';
 
   meta = with lib; {
