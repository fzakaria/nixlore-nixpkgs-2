From: "mar-jac" <55053226+mar-jac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Update default.nix
Date: Fri, 10 Mar 2023 22:06:03 +0000
Message-ID: <220565.patch.1ee4f792f409@nixpkgs.nixlore.dev>
In-Reply-To: <220565@nixpkgs.nixlore.dev>
References: <220565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220565/commits/1ee4f792f40935c2dda1f07dbd32af4c275b753e
X-GitHub-Login: mar-jac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tmpreaper/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/tools/misc/tmpreaper/default.nix b/pkgs/tools/misc/tmpreaper/default.nix
index 9969e817b8d9..d88590b789e7 100644
--- a/pkgs/tools/misc/tmpreaper/default.nix
+++ b/pkgs/tools/misc/tmpreaper/default.nix
@@ -9,9 +9,6 @@ stdenv.mkDerivation rec {
     sha256 = "1ca94d156eb68160ec9b6ed8b97d70fbee996de21437f0cf7d0c3b46709fecbc";
   };
 
-  homepage = "https://packages.debian.org/sid/tmpreaper";
-  license = "GPL-2.0-only";
-
   dependsBuild = [ autoreconfHook ];
   dependsRun = [ e2fsprogs ];
 
