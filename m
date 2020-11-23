From: "Stefan Junker" <mail@stefanjunker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! wezterm: initial package
Date: Mon, 23 Nov 2020 20:16:14 +0000
Message-ID: <104704.patch.9957c0e18aba@nixpkgs.nixlore.dev>
In-Reply-To: <104704@nixpkgs.nixlore.dev>
References: <104704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104704/commits/9957c0e18abac09b0f2e1ef60225c0b6a567463a
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/wezterm/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
index 7a0cf13b0c78..35b2500c7c97 100644
--- a/pkgs/applications/terminal-emulators/wezterm/default.nix
+++ b/pkgs/applications/terminal-emulators/wezterm/default.nix
@@ -53,8 +53,9 @@ rustPlatform.buildRustPackage {
     repo = pname;
     rev = "3bd8d8c84591f4d015ff9a47ddb478e55c231fda";
     sha256 = "13xf3685kir4p159hsxrqkj9p2lwgfp0n13h9zadslrd44l8b8j8";
+    fetchSubmodules = true;
   };
-  cargoSha256 = "1i983ix7kdq7kd1i14kk3ra7jiihrd7n4pxmfifbj48g3kyxn2pq";
+  cargoSha256 = "1ghjpyd3f5dqi6bblr6d2lihdschpyj5djfd1600hvb41x75lmhx";
 
   nativeBuildInputs = [
     pkg-config
