From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] nixops_unstable: Set meta.mainProgram
Date: Tue, 06 Jun 2023 17:09:47 +0000
Message-ID: <236310.patch.c982eeacaa6d@nixpkgs.nixlore.dev>
In-Reply-To: <236310@nixpkgs.nixlore.dev>
References: <236310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236310/commits/c982eeacaa6d1640997826581c4fb26251e4c13a
X-GitHub-Login: joee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7f3706f7e1cd6a9ef388733ae4c6d3b83df1ccc4)
---
 pkgs/applications/networking/cluster/nixops/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/cluster/nixops/default.nix b/pkgs/applications/networking/cluster/nixops/default.nix
index 581bfd90f41e..012625a2b051 100644
--- a/pkgs/applications/networking/cluster/nixops/default.nix
+++ b/pkgs/applications/networking/cluster/nixops/default.nix
@@ -31,6 +31,7 @@ let
                   maintainers = with lib.maintainers; [ adisbladis aminechikhaoui eelco rob domenkozar ];
                   platforms = lib.platforms.unix;
                   license = lib.licenses.lgpl3;
+                  mainProgram = "nixops";
                 };
 
               }
