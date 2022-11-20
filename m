From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/editors/notepadqq/default.nix
Date: Sun, 20 Nov 2022 18:36:46 +0000
Message-ID: <202075.patch.6227c6172b0a@nixpkgs.nixlore.dev>
In-Reply-To: <202075@nixpkgs.nixlore.dev>
References: <202075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202075/commits/6227c6172b0aefee38f8b20ce4fc3ff12f92e97b
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/notepadqq/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/notepadqq/default.nix b/pkgs/applications/editors/notepadqq/default.nix
index 366fa00647a1..3aa08559bdf7 100644
--- a/pkgs/applications/editors/notepadqq/default.nix
+++ b/pkgs/applications/editors/notepadqq/default.nix
@@ -13,8 +13,7 @@
 
 mkDerivation rec {
   pname = "notepadqq";
-  # shipping a beta build as there's no proper release which supports
-  # qtwebengine
+  # shipping a beta build as there's no proper release which supports qtwebengine
   version = "2.0.0-beta";
 
   src = fetchFromGitHub {
