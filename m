From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] virtiofsd: s/sha256/hash/
Date: Thu, 20 Jul 2023 22:34:52 +0000
Message-ID: <244585.patch.a6f4eb0eadb9@nixpkgs.nixlore.dev>
In-Reply-To: <244585@nixpkgs.nixlore.dev>
References: <244585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244585/commits/a6f4eb0eadb9489ec30106db8e5c5df0ea953286
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/servers/misc/virtiofsd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/misc/virtiofsd/default.nix b/pkgs/servers/misc/virtiofsd/default.nix
index b28ab1de1116..33c42bf4a774 100644
--- a/pkgs/servers/misc/virtiofsd/default.nix
+++ b/pkgs/servers/misc/virtiofsd/default.nix
@@ -8,7 +8,7 @@ rustPlatform.buildRustPackage rec {
     owner = "virtio-fs";
     repo = "virtiofsd";
     rev = "v${version}";
-    sha256 = "sha256-YihxXoWcJHy7IT27x9TOM46R66IfosLz8ZKFsWCL3K0=";
+    hash = "sha256-YihxXoWcJHy7IT27x9TOM46R66IfosLz8ZKFsWCL3K0=";
   };
 
   cargoHash = "sha256-lNtZFcbOITP9S7N/EevMs2XZcDnF5JDbGNPyn5r5Q0Q=";
