From: "Klaymore" <klaymorer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Added self to maintainers list
Date: Thu, 31 Mar 2022 03:31:15 +0000
Message-ID: <166525.patch.e13107fb96d2@nixpkgs.nixlore.dev>
In-Reply-To: <166525@nixpkgs.nixlore.dev>
References: <166525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166525/commits/e13107fb96d2b5dc1aec636a55b7f72f05212837
X-GitHub-Login: K1aymore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                    | 7 +++++++
 pkgs/games/minecraft-fabric-servers/derivation.nix | 2 +-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e72c07ac80e1..9e18f1f4cde4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6299,6 +6299,13 @@
     githubId = 66669;
     name = "Jeff Zellner";
   };
+  K1aymore = {
+    name = "Carl Klay";
+    email = "klaymorer@protonmail.com";
+    matrix = "@klaymore:klaymore.me";
+    github = "K1aymore";
+    githubId = 75699983;
+  };
   k4leg = {
     name = "k4leg";
     email = "python.bogdan@gmail.com";
diff --git a/pkgs/games/minecraft-fabric-servers/derivation.nix b/pkgs/games/minecraft-fabric-servers/derivation.nix
index a929e8e40aa5..fd0e18ea4df9 100644
--- a/pkgs/games/minecraft-fabric-servers/derivation.nix
+++ b/pkgs/games/minecraft-fabric-servers/derivation.nix
@@ -30,6 +30,6 @@ stdenv.mkDerivation {
     homepage = "https://fabricmc.net";
     license = licenses.unfreeRedistributable;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ thoughtpolice tomberek costrouc jyooru ];
+    maintainers = with maintainers; [ K1aymore ];
   };
 }
