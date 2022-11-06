From: "K1aymore" <klaymorer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Added self as maintainer
Date: Sun, 06 Nov 2022 19:59:26 +0000
Message-ID: <199893.patch.3b34b38e198d@nixpkgs.nixlore.dev>
In-Reply-To: <199893@nixpkgs.nixlore.dev>
References: <199893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199893/commits/3b34b38e198dac61f01171f8928db28e35d2d308
X-GitHub-Login: K1aymore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix             | 6 ++++++
 pkgs/games/minecraft-servers/derivation.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 85dfc9c1f008..5b4814de93aa 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6998,6 +6998,12 @@
     githubId = 66669;
     name = "Jeff Zellner";
   };
+  k1aymore = {
+    email = "klaymorer@protonmail.com";
+    name = "Carl Klay";
+    github = "K1aymore";
+    githubId = 75699983;
+  };
   k3a = {
     email = "git+nix@catmail.app";
     name = "Mario Hros";
diff --git a/pkgs/games/minecraft-servers/derivation.nix b/pkgs/games/minecraft-servers/derivation.nix
index 5e153d439bbf..5eb13064afee 100644
--- a/pkgs/games/minecraft-servers/derivation.nix
+++ b/pkgs/games/minecraft-servers/derivation.nix
@@ -32,6 +32,6 @@ stdenv.mkDerivation {
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.unfreeRedistributable;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ thoughtpolice tomberek costrouc jyooru ];
+    maintainers = with maintainers; [ thoughtpolice tomberek costrouc jyooru k1aymore ];
   };
 }
