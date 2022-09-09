From: "Infinidoge" <infinidoge@doge-inc.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] discord: add infinidoge to maintainers
Date: Fri, 09 Sep 2022 12:35:29 +0000
Message-ID: <190492.patch.f46bc2dd02df@nixpkgs.nixlore.dev>
In-Reply-To: <190492@nixpkgs.nixlore.dev>
References: <190492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190492/commits/f46bc2dd02df23719d50b1d334819ceac5977104
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/discord/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index f6b94b6f4e30..f8a10e48f52d 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -53,7 +53,7 @@ let
     downloadPage = "https://discordapp.com/download";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
-    maintainers = with maintainers; [ MP2E devins2518 artturin ];
+    maintainers = with maintainers; [ MP2E devins2518 artturin infinidoge ];
     platforms = [ "x86_64-linux" "x86_64-darwin" ]
       ++ lib.optionals (branch != "stable") [ "aarch64-darwin" ];
   };
