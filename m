From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] colima: drop meta.platforms
Date: Wed, 29 Jun 2022 06:23:20 +0000
Message-ID: <179522.patch.62b5ad1363dc@nixpkgs.nixlore.dev>
In-Reply-To: <179522@nixpkgs.nixlore.dev>
References: <179522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179522/commits/62b5ad1363dc5a70edf1a630ca0939ab2b0c6a2f
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

because we use the default value of `platforms.darwin ++
platforms.linux`

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
Co-authored-by: Atemu <Atemu@users.noreply.github.com>
---
 pkgs/applications/virtualization/colima/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
index f4c8eb6edc43..a5feca744e3b 100644
--- a/pkgs/applications/virtualization/colima/default.nix
+++ b/pkgs/applications/virtualization/colima/default.nix
@@ -58,7 +58,6 @@ buildGoModule rec {
     description = "Container runtimes with minimal setup";
     homepage = "https://github.com/abiosoft/colima";
     license = licenses.mit;
-    platforms = [ "aarch64-linux" "aarch64-darwin" "x86_64-linux" "x86_64-darwin" ];
     maintainers = with maintainers; [ aaschmid tricktron ];
   };
 }
