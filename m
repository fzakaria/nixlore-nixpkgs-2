From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Fri, 04 Mar 2022 18:12:33 +0000
Message-ID: <162801.patch.74aa8edfbee5@nixpkgs.nixlore.dev>
In-Reply-To: <162801@nixpkgs.nixlore.dev>
References: <162801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162801/commits/74aa8edfbee583f6200013e03e111bcefb0c44ea
X-GitHub-Login: juboba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/smug/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/smug/default.nix b/pkgs/tools/misc/smug/default.nix
index 41ae21ebadee..cf78662620ce 100644
--- a/pkgs/tools/misc/smug/default.nix
+++ b/pkgs/tools/misc/smug/default.nix
@@ -17,7 +17,7 @@ buildGoModule rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  ldflags = [ "-X=main.version=${version}" ];
+  ldflags = [ "-s" "-w" "-X=main.version=${version}" ];
 
   postInstall = ''
     installManPage ./man/man1/smug.1
