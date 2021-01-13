From: "ilian" <ilian@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] bonzomatic: update maintainers
Date: Wed, 13 Jan 2021 16:35:46 +0000
Message-ID: <109293.patch.e10bf333278a@nixpkgs.nixlore.dev>
In-Reply-To: <109293@nixpkgs.nixlore.dev>
References: <109293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109293/commits/e10bf333278a8298231fc73dac350caf6aa12f68
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/bonzomatic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/bonzomatic/default.nix b/pkgs/applications/editors/bonzomatic/default.nix
index df54f710d9c5..4b6480639b37 100644
--- a/pkgs/applications/editors/bonzomatic/default.nix
+++ b/pkgs/applications/editors/bonzomatic/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
       unlicense
       unfreeRedistributable # contains libbass.so in repository
     ];
-    maintainers = [ maintainers.nocent ];
+    maintainers = [ maintainers.ilian ];
     platforms = [ "i686-linux" "x86_64-linux" ];
   };
 }
