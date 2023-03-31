From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netcat-gnu: Add mainProgram
Date: Fri, 31 Mar 2023 09:38:42 +0000
Message-ID: <224051.patch.8904bce13b78@nixpkgs.nixlore.dev>
In-Reply-To: <224051@nixpkgs.nixlore.dev>
References: <224051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224051/commits/8904bce13b78a969e0478297757b77833268de3e
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/netcat/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/netcat/default.nix b/pkgs/tools/networking/netcat/default.nix
index 1443794b7447..7d7806f1997e 100644
--- a/pkgs/tools/networking/netcat/default.nix
+++ b/pkgs/tools/networking/netcat/default.nix
@@ -12,6 +12,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Utility which reads and writes data across network connections";
     homepage = "https://netcat.sourceforge.net/";
+    mainProgram = "netcat";
     license = licenses.gpl2Plus;
     platforms = platforms.unix;
   };
