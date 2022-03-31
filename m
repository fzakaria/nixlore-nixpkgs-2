From: "Klaymore" <klaymorer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Added package to all-packages
Date: Thu, 31 Mar 2022 03:31:16 +0000
Message-ID: <166525.patch.1a9e19a2532e@nixpkgs.nixlore.dev>
In-Reply-To: <166525@nixpkgs.nixlore.dev>
References: <166525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166525/commits/1a9e19a2532eaf05b0495b3112c4b5a5cfa3f29c
X-GitHub-Login: K1aymore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c5312c987727..30b2d9f1706b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31424,6 +31424,7 @@ with pkgs;
 
   minecraftServers = import ../games/minecraft-servers { inherit callPackage lib javaPackages; };
   minecraft-server = minecraftServers.vanilla; # backwards compatibility
+  minecraftFabricServers = import ../games/minecraft-fabric-servers { inherit callPackage lib javaPackages; };
 
   moon-buggy = callPackage ../games/moon-buggy { };
 
