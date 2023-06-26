From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabian@deal-engine.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mill: add zenithal as maintainer
Date: Mon, 26 Jun 2023 21:59:02 +0000
Message-ID: <240011.patch.e87cb08ecff6@nixpkgs.nixlore.dev>
In-Reply-To: <240011@nixpkgs.nixlore.dev>
References: <240011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240011/commits/e87cb08ecff62fe0a8026e6b66b8050d1d50a008
X-GitHub-Login: fabianhjr-dealengine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/mill/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/mill/default.nix b/pkgs/development/tools/build-managers/mill/default.nix
index a028bbb07826..ff38657334da 100644
--- a/pkgs/development/tools/build-managers/mill/default.nix
+++ b/pkgs/development/tools/build-managers/mill/default.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
       SBT, but can also be extended to support any other language or platform via
       modules (written in Java or Scala) or through an external subprocesses.
     '';
-    maintainers = with maintainers; [ scalavision ];
+    maintainers = with maintainers; [ scalavision zenithal ];
     platforms = lib.platforms.all;
   };
 }
