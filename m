From: =?utf-8?q?Joel_H=C3=B6ner?= <joel@zyantific.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopls: explicitly set mainProgram
Date: Thu, 28 Sep 2023 20:47:00 +0000
Message-ID: <257899.patch.e93279e0fc55@nixpkgs.nixlore.dev>
In-Reply-To: <257899@nixpkgs.nixlore.dev>
References: <257899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257899/commits/e93279e0fc5570299067a4fab44e81b52c209a34
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/language-servers/gopls/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/language-servers/gopls/default.nix b/pkgs/development/tools/language-servers/gopls/default.nix
index 55b473cd881a..0c0213582722 100644
--- a/pkgs/development/tools/language-servers/gopls/default.nix
+++ b/pkgs/development/tools/language-servers/gopls/default.nix
@@ -24,5 +24,6 @@ buildGoModule rec {
     homepage = "https://github.com/golang/tools/tree/master/gopls";
     license = licenses.bsd3;
     maintainers = with maintainers; [ mic92 rski SuperSandro2000 zimbatm ];
+    mainProgram = "gopls";
   };
 }
