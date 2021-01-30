From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Update pkgs/data/fonts/kreative-square-fonts/default.nix
Date: Sat, 30 Jan 2021 01:56:43 +0000
Message-ID: <111238.patch.73f574d1bc62@nixpkgs.nixlore.dev>
In-Reply-To: <111238@nixpkgs.nixlore.dev>
References: <111238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111238/commits/73f574d1bc62e9398bbbf44ffaae1010f8d9627e
X-GitHub-Login: listx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/kreative-square-fonts/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/data/fonts/kreative-square-fonts/default.nix b/pkgs/data/fonts/kreative-square-fonts/default.nix
index 49cb7bd80acb..c9e51319733f 100644
--- a/pkgs/data/fonts/kreative-square-fonts/default.nix
+++ b/pkgs/data/fonts/kreative-square-fonts/default.nix
@@ -3,6 +3,7 @@
 let
   pname = "kreative-square-fonts";
   version = "unstable-2021-01-29";
+in
 fetchFromGitHub {
   name = "${pname}-${version}";
 
