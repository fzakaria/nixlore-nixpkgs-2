From: "Zach" <zach@hipcreativeinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] use `teams.beam.members` to add beam team to maintainers
Date: Mon, 03 May 2021 03:37:03 +0000
Message-ID: <121555.patch.bc53f47aa49d@nixpkgs.nixlore.dev>
In-Reply-To: <121555@nixpkgs.nixlore.dev>
References: <121555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121555/commits/bc53f47aa49d911db38dcd7166535ab64a765238
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/mix2nix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/mix2nix/default.nix b/pkgs/development/tools/mix2nix/default.nix
index 9fadaae89eae..893b43f83a35 100644
--- a/pkgs/development/tools/mix2nix/default.nix
+++ b/pkgs/development/tools/mix2nix/default.nix
@@ -19,6 +19,6 @@ stdenv.mkDerivation {
   meta = with lib; {
     description = "Generate nix expressions from mix.lock file.";
     license = licenses.mit;
-    maintainers = with maintainers; [ ydlr beam ];
+    maintainers = with maintainers; [ ydlr ] ++ teams.beams.members;
   };
 }
