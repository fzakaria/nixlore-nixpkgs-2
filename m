From: "Pavel Zolotarevskiy" <contact@flexagoon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] maintainers: rename sogreatandpowerfull to sogreatandpowerful
Date: Mon, 13 Mar 2023 16:12:31 +0000
Message-ID: <221013.patch.a30b31a93e5b@nixpkgs.nixlore.dev>
In-Reply-To: <221013@nixpkgs.nixlore.dev>
References: <221013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221013/commits/a30b31a93e5b00c73aeae466de37917416619a8b
X-GitHub-Login: flexagoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                           | 2 +-
 pkgs/applications/terminal-emulators/darktile/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e6084f69f66a..7a2bbf56fb6f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14016,7 +14016,7 @@
     githubId = 3371635;
     name = "Salar Rahmanian";
   };
-  sogreatandpowerfull = {
+  sogreatandpowerful = {
     email = "sogreatandpowerful@tuta.io";
     github = "sogreatandpowerfull";
     githubId = 114095654;
diff --git a/pkgs/applications/terminal-emulators/darktile/default.nix b/pkgs/applications/terminal-emulators/darktile/default.nix
index 17468b03fddf..730d626c5413 100644
--- a/pkgs/applications/terminal-emulators/darktile/default.nix
+++ b/pkgs/applications/terminal-emulators/darktile/default.nix
@@ -60,6 +60,6 @@ stdenv.mkDerivation rec {
     downloadPage = "https://github.com/liamg/darktile/releases";
     changelog = "https://github.com/liamg/darktile/releases/tag/v${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [ sogreatandpowerfull ];
+    maintainers = with maintainers; [ sogreatandpowerful ];
   };
 }
