From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] urbanterror: update `meta.homepage` attribute, use `https`
Date: Sat, 19 Aug 2023 16:55:19 +0000
Message-ID: <250216.patch.47db9561ffd2@nixpkgs.nixlore.dev>
In-Reply-To: <250216@nixpkgs.nixlore.dev>
References: <250216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250216/commits/47db9561ffd26154813d4f9873dbadd608c7076f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/urbanterror/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/urbanterror/default.nix b/pkgs/games/urbanterror/default.nix
index 22f434bc4bc7..6f20d59d3297 100644
--- a/pkgs/games/urbanterror/default.nix
+++ b/pkgs/games/urbanterror/default.nix
@@ -94,7 +94,7 @@ stdenv.mkDerivation rec {
       tactical shooter; somewhat realism based, but the motto is "fun over
       realism". This results in a very unique, enjoyable and addictive game.
     '';
-    homepage = "http://www.urbanterror.info";
+    homepage = "https://www.urbanterror.info";
     license = licenses.unfreeRedistributable;
     mainProgram = "urbanterror";
     maintainers = with maintainers; [ astsmtl drupol ];
