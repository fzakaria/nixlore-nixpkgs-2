From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] relpipe: Use gpl3Plus for license.
Date: Mon, 08 Jun 2020 05:38:19 +0000
Message-ID: <89787.patch.bbb1f4ac2f34@nixpkgs.nixlore.dev>
In-Reply-To: <89787@nixpkgs.nixlore.dev>
References: <89787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89787/commits/bbb1f4ac2f3409783c2b2d7a7b8691489dc9079d
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is more accurate. Requested from code review.
---
 pkgs/tools/text/relpipe/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/relpipe/default.nix b/pkgs/tools/text/relpipe/default.nix
index 6768ed2ed22e..e0603972e92b 100644
--- a/pkgs/tools/text/relpipe/default.nix
+++ b/pkgs/tools/text/relpipe/default.nix
@@ -30,7 +30,7 @@ let
       meta = with lib; {
         maintainers = [ maintainers.MostAwesomeDude ];
         homepage = https://relational-pipes.globalcode.info/;
-        license = licenses.gpl3;
+        license = licenses.gpl3Plus;
         description = "An open data format designed for streaming structured data between two processes";
       };
     };
