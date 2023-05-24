From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clonehero: update src url
Date: Wed, 24 May 2023 22:01:46 +0000
Message-ID: <233879.patch.835b88964316@nixpkgs.nixlore.dev>
In-Reply-To: <233879@nixpkgs.nixlore.dev>
References: <233879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233879/commits/835b889643161f12b3f8f5c5ae917a1d35239354
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/clonehero/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/clonehero/default.nix b/pkgs/games/clonehero/default.nix
index cf1fad8d945b..778734d48261 100644
--- a/pkgs/games/clonehero/default.nix
+++ b/pkgs/games/clonehero/default.nix
@@ -18,8 +18,8 @@ stdenv.mkDerivation rec {
   version = "0.23.2.2";
 
   src = fetchurl {
-    url = "http://dl.clonehero.net/${name}-v${lib.removePrefix "0" version}/${name}-linux.tar.gz";
-    sha256 = "0k9jcnd55yhr42gj8cmysd18yldp4k3cpk4z884p2ww03fyfq7mi";
+    url = "https://pubdl.clonehero.net/clonehero-v${lib.removePrefix "0" version}/clonehero-linux.tar.gz";
+    hash = "sha256-sR7svBuAc3EJQp/My8Ykt1GPQtO+MiSfIBn6UpplMk0=";
   };
 
   outputs = [ "out" "doc" ];
