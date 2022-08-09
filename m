From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/misc/sysbench/default.nix
Date: Tue, 09 Aug 2022 04:55:05 +0000
Message-ID: <185750.patch.b4d75c9288de@nixpkgs.nixlore.dev>
In-Reply-To: <185750@nixpkgs.nixlore.dev>
References: <185750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185750/commits/b4d75c9288de768f3b95330082974519e24d5437
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/sysbench/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/misc/sysbench/default.nix b/pkgs/development/tools/misc/sysbench/default.nix
index 628920456504..1e15c6ab0f2f 100644
--- a/pkgs/development/tools/misc/sysbench/default.nix
+++ b/pkgs/development/tools/misc/sysbench/default.nix
@@ -51,7 +51,6 @@ stdenv.mkDerivation rec {
     downloadPage = "https://github.com/akopytov/sysbench/releases/tag/${version}";
     changelog = "https://github.com/akopytov/sysbench/blob/${version}/ChangeLog";
     license = lib.licenses.gpl2;
-    mainProgram = pname;
     platforms = lib.platforms.unix;
   };
 }
