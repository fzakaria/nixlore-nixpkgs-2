From: "Manu [tennox]" <tennox+git@txlab.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] fix: remove trailing newline
Date: Wed, 07 Jun 2023 20:24:39 +0000
Message-ID: <236516.patch.e1d938a00a8e@nixpkgs.nixlore.dev>
In-Reply-To: <236516@nixpkgs.nixlore.dev>
References: <236516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236516/commits/e1d938a00a8ebf79df48a1c83ca09058ad8f07d4
X-GitHub-Login: tennox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6b6c774bb772..3512c353c7b1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2068,7 +2068,7 @@ with pkgs;
   tailwindcss = callPackage ../development/tools/tailwindcss { };
 
   task-keeper = callPackage ../tools/misc/task-keeper { };
-  
+
   tauon = callPackage ../applications/audio/tauon { };
 
   tere = callPackage ../tools/misc/tere { };
