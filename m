From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xurls: remove unnecessary platforms and mainProgram
Date: Mon, 04 Apr 2022 03:44:12 +0000
Message-ID: <167123.patch.7591fec329e3@nixpkgs.nixlore.dev>
In-Reply-To: <167123@nixpkgs.nixlore.dev>
References: <167123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167123/commits/7591fec329e34f31739aea31cbd582174063e737
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/xurls/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/text/xurls/default.nix b/pkgs/tools/text/xurls/default.nix
index 40fd854adca5..4da65d9af027 100644
--- a/pkgs/tools/text/xurls/default.nix
+++ b/pkgs/tools/text/xurls/default.nix
@@ -19,8 +19,6 @@ buildGoModule rec {
     description = "Extract urls from text";
     homepage = "https://github.com/mvdan/xurls";
     maintainers = with maintainers; [ koral ];
-    platforms = platforms.unix;
     license = licenses.bsd3;
-    mainProgram = "xurls";
   };
 }
