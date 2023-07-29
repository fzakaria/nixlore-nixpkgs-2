From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] xine-ui: split outputs
Date: Sat, 29 Jul 2023 16:33:20 +0000
Message-ID: <246070.patch.7fd1372376fb@nixpkgs.nixlore.dev>
In-Reply-To: <246070@nixpkgs.nixlore.dev>
References: <246070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246070/commits/7fd1372376fbd4f7090440ea6e4c02dca252143a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/xine/ui.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/video/xine/ui.nix b/pkgs/applications/video/xine/ui.nix
index 471610bcf514..2437705ceac9 100644
--- a/pkgs/applications/video/xine/ui.nix
+++ b/pkgs/applications/video/xine/ui.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-1NSQ1c7OcOK7mEnJ5ILyz4evAwLUUbYUR2/cw2Qs2cM=";
   };
 
+  outputs = [ "out" "dev" "lib" "man" ];
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
