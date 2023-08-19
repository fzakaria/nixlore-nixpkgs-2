From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] urbanterror: add `drupol` as maintainer
Date: Sat, 19 Aug 2023 16:55:17 +0000
Message-ID: <250216.patch.ea53c4bd1bc8@nixpkgs.nixlore.dev>
In-Reply-To: <250216@nixpkgs.nixlore.dev>
References: <250216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250216/commits/ea53c4bd1bc84972cc3017bc142971d074857324
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/urbanterror/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/urbanterror/default.nix b/pkgs/games/urbanterror/default.nix
index 993d0f2752d7..d370d02a249e 100644
--- a/pkgs/games/urbanterror/default.nix
+++ b/pkgs/games/urbanterror/default.nix
@@ -96,7 +96,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "http://www.urbanterror.info";
     license = licenses.unfreeRedistributable;
-    maintainers = with maintainers; [ astsmtl ];
+    maintainers = with maintainers; [ astsmtl drupol ];
     platforms = platforms.linux;
     hydraPlatforms = [];
   };
