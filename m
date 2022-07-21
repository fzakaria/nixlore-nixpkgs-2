From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tagname is unfs3 (pname) not unfs
Date: Thu, 21 Jul 2022 07:58:45 +0000
Message-ID: <182309.patch.f98b882abcb4@nixpkgs.nixlore.dev>
In-Reply-To: <182309@nixpkgs.nixlore.dev>
References: <182309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182309/commits/f98b882abcb41fe8f08b0a706cc2d489bf8911a6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/unfs3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/unfs3/default.nix b/pkgs/servers/unfs3/default.nix
index 0282288062e7..7148dc529f3f 100644
--- a/pkgs/servers/unfs3/default.nix
+++ b/pkgs/servers/unfs3/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "unfs3";
     repo = pname;
-    rev = "refs/tags/unfs-${version}";
+    rev = "refs/tags/${pname}-${version}";
     hash = "";
   };
 
