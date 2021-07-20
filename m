From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powerline-go: fix version number
Date: Tue, 20 Jul 2021 16:40:09 +0000
Message-ID: <130813.patch.50e45c0f96cf@nixpkgs.nixlore.dev>
In-Reply-To: <130813@nixpkgs.nixlore.dev>
References: <130813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130813/commits/50e45c0f96cfb54bda43d90170a127dbc8e8e2ab
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/powerline-go/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/powerline-go/default.nix b/pkgs/tools/misc/powerline-go/default.nix
index eff23b55df9d..004bebaebbea 100644
--- a/pkgs/tools/misc/powerline-go/default.nix
+++ b/pkgs/tools/misc/powerline-go/default.nix
@@ -5,7 +5,7 @@
 
 buildGoModule rec {
   pname = "powerline-go";
-  version = "2021-07-15";
+  version = "unstable-2021-07-15";
 
   src = fetchFromGitHub {
     owner = "justjanne";
