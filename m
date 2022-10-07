From: "Dennis Felsing" <dennis@felsin9.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] DDNet homepage moved to ddnet.org
Date: Fri, 07 Oct 2022 08:09:39 +0000
Message-ID: <194886.patch.8c071a1a186f@nixpkgs.nixlore.dev>
In-Reply-To: <194886@nixpkgs.nixlore.dev>
References: <194886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194886/commits/8c071a1a186f1837af50d084105579c0e5500953
X-GitHub-Login: def-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ddnet/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/ddnet/default.nix b/pkgs/games/ddnet/default.nix
index 543d79e429be..eed383a3ab1e 100644
--- a/pkgs/games/ddnet/default.nix
+++ b/pkgs/games/ddnet/default.nix
@@ -82,7 +82,7 @@ stdenv.mkDerivation rec {
       compete against the best in international tournaments,
       design your own maps, or run your own server.
     '';
-    homepage = "https://ddnet.tw";
+    homepage = "https://ddnet.org";
     license = licenses.asl20;
     maintainers = with maintainers; [ sirseruju lom ];
     mainProgram = "DDNet";
