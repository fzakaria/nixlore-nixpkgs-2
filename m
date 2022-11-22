From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/text/d2/default.nix
Date: Tue, 22 Nov 2022 14:37:20 +0000
Message-ID: <202355.patch.9044046541f7@nixpkgs.nixlore.dev>
In-Reply-To: <202355@nixpkgs.nixlore.dev>
References: <202355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202355/commits/9044046541f75f00dafdf93d0eb9b96a640cce51
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/d2/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/text/d2/default.nix b/pkgs/tools/text/d2/default.nix
index 86cc2716252e..3d7774c029ad 100644
--- a/pkgs/tools/text/d2/default.nix
+++ b/pkgs/tools/text/d2/default.nix
@@ -25,7 +25,9 @@ buildGoModule rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  postInstall = "installManPage ci/release/template/man/d2.1";
+  postInstall = ''
+    installManPage ci/release/template/man/d2.1
+  '';
 
   subPackages = [ "cmd/d2" ];
 
