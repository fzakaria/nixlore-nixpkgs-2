From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fmt_8: 8.0.1 -> 8.1.1
Date: Wed, 29 Jun 2022 15:54:42 +0000
Message-ID: <179584.patch.5bcec70433a8@nixpkgs.nixlore.dev>
In-Reply-To: <179584@nixpkgs.nixlore.dev>
References: <179584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179584/commits/5bcec70433a8ef270f27d98cd23b9b35ad8a86b3
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-wayland waybar needs this
and nixpkgs waybar will need this

https://github.com/Alexays/Waybar/commit/36aa22189bb0c4cf5f916d89298a39ed730018b8
---
 pkgs/development/libraries/fmt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
index 3fee016175bc..efc403f2f214 100644
--- a/pkgs/development/libraries/fmt/default.nix
+++ b/pkgs/development/libraries/fmt/default.nix
@@ -49,7 +49,7 @@ in
   };
 
   fmt_8 = generic {
-    version = "8.0.1";
-    sha256 = "1mnvxqsan034d2jiqnw2yvkljl7lwvhakmj5bscwp1fpkn655bbw";
+    version = "8.1.1";
+    sha256 = "sha256-leb2800CwdZMJRWF5b1Y9ocK0jXpOX/nwo95icDf308=";
   };
 }
