From: "B Cohen" <brian.cohen.88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] missed whitespace
Date: Fri, 27 May 2022 00:48:47 +0000
Message-ID: <174827.patch.d9cc2c8e73b2@nixpkgs.nixlore.dev>
In-Reply-To: <174827@nixpkgs.nixlore.dev>
References: <174827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174827/commits/d9cc2c8e73b2e1afeeb7ff12843278442769ab3c
X-GitHub-Login: NOTtheMessiah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/gnote/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/gnote/default.nix b/pkgs/applications/office/gnote/default.nix
index 60775b3de2e4..b61b2c847558 100644
--- a/pkgs/applications/office/gnote/default.nix
+++ b/pkgs/applications/office/gnote/default.nix
@@ -1,4 +1,4 @@
-#{ stdenv, lib, meson }: 
+#{ stdenv, lib, meson }:
 with import <nixpkgs> {};
 stdenv.mkDerivation rec {
   pname = "gnote";
