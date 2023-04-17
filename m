From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] abiword: set strictDeps=true
Date: Mon, 17 Apr 2023 00:50:08 +0000
Message-ID: <226557.patch.10d06c610fb8@nixpkgs.nixlore.dev>
In-Reply-To: <226557@nixpkgs.nixlore.dev>
References: <226557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226557/commits/10d06c610fb80e724a53599b87a831f63b927866
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/abiword/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/office/abiword/default.nix b/pkgs/applications/office/abiword/default.nix
index ab53692cf806..b90b23a3905a 100644
--- a/pkgs/applications/office/abiword/default.nix
+++ b/pkgs/applications/office/abiword/default.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation rec {
     goffice
   ];
 
+  strictDeps = true;
   enableParallelBuilding = true;
 
   meta = with lib; {
