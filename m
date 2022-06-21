From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mattermost: Don't restrict system types
Date: Tue, 21 Jun 2022 00:17:14 +0000
Message-ID: <178389.patch.627579b71a42@nixpkgs.nixlore.dev>
In-Reply-To: <178389@nixpkgs.nixlore.dev>
References: <178389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178389/commits/627579b71a4243f833445fb96c312d283b198651
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mattermost/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/mattermost/default.nix b/pkgs/servers/mattermost/default.nix
index db01a48b61a3..c8b8d4ffb060 100644
--- a/pkgs/servers/mattermost/default.nix
+++ b/pkgs/servers/mattermost/default.nix
@@ -46,6 +46,5 @@ buildGo118Module rec {
     homepage = "https://www.mattermost.org";
     license = with licenses; [ agpl3 asl20 ];
     maintainers = with maintainers; [ fpletz ryantm numinit kranzes ];
-    platforms = [ "x86_64-linux" ];
   };
 }
