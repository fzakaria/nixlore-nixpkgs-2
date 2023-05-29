From: "Pavel Anpin" <pavel@anpin.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] codeium: updated installation description
Date: Mon, 29 May 2023 14:51:46 +0000
Message-ID: <234808.patch.cea30aed2c6d@nixpkgs.nixlore.dev>
In-Reply-To: <234808@nixpkgs.nixlore.dev>
References: <234808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234808/commits/cea30aed2c6db6f5156f6e985634049ff1d77e24
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/codeium/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/codeium/default.nix b/pkgs/development/tools/codeium/default.nix
index cae959297fc3..afd9241f0bac 100644
--- a/pkgs/development/tools/codeium/default.nix
+++ b/pkgs/development/tools/codeium/default.nix
@@ -54,7 +54,7 @@ in stdenv.mkDerivation rec {
       bin/language_server_x must be symlinked into the plugin directory, replacing the existing binary.
       For example:
       ```shell
-      ln -s /run/current-system/sw/bin/codeium_language_server ~/.local/share/JetBrains/Rider2023.1/codeium/f1c80c965ed51164cc8af59131e9a4d4fc13f878/language_server_linux_x64
+      ln -s "$(which codeium_language_server)" /home/a/.local/share/JetBrains/Rider2023.1/codeium/662505c9b23342478d971f66a530cd102ae35df7/language_server_linux_x64
       ```
     '';
     homepage = "https://codeium.com/";
