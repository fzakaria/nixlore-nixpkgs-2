From: =?utf-8?q?Elizabeth_Pa=C5=BA?= <me@ehllie.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] fixup! codequestion: init at 2.0.0
Date: Mon, 10 Oct 2022 19:43:37 +0000
Message-ID: <195402.patch.6563ff19082e@nixpkgs.nixlore.dev>
In-Reply-To: <195402@nixpkgs.nixlore.dev>
References: <195402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195402/commits/6563ff19082e29acab90b8af8c3802ee252e67d4
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/codequestion/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/codequestion/default.nix b/pkgs/development/tools/codequestion/default.nix
index 6cd8a4fd863a..ac7aaba5a43e 100644
--- a/pkgs/development/tools/codequestion/default.nix
+++ b/pkgs/development/tools/codequestion/default.nix
@@ -24,7 +24,7 @@ buildPythonApplication rec {
 
   meta = with lib; {
     homepage = "https://github.com/neuml/codequestion";
-    description = "Semantic search for developers ";
+    description = "Semantic search for developers";
     license = licenses.asl20;
     maintainers = with maintainers; [ ehllie ];
   };
