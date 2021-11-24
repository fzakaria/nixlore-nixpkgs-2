From: =?utf-8?q?Samuel_Gr=C3=A4fenstein?= <git@samuelgrf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] htop-vim: add meta.mainProgram
Date: Wed, 24 Nov 2021 13:48:22 +0000
Message-ID: <147257.patch.d7c5b5221e8b@nixpkgs.nixlore.dev>
In-Reply-To: <147257@nixpkgs.nixlore.dev>
References: <147257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147257/commits/d7c5b5221e8b55674a710fdfcf3b4287e5180807
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 63a61947b9bb1fef05ebeead5f43c2c1d2a7cc83)
---
 pkgs/tools/system/htop/htop-vim.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/system/htop/htop-vim.nix b/pkgs/tools/system/htop/htop-vim.nix
index cd29bfa6e8ac..05af41ae0ce4 100644
--- a/pkgs/tools/system/htop/htop-vim.nix
+++ b/pkgs/tools/system/htop/htop-vim.nix
@@ -17,5 +17,6 @@ htop.overrideAttrs (oldAttrs: rec {
     license = licenses.gpl2Only;
     platforms = platforms.all;
     maintainers = with maintainers; [ thiagokokada ];
+    mainProgram = "htop";
   };
 })
