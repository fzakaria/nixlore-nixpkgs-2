From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] teamspeak_client: add myself to maintainers
Date: Sun, 09 Jul 2023 20:23:29 +0000
Message-ID: <242531.patch.4535fcd653bf@nixpkgs.nixlore.dev>
In-Reply-To: <242531@nixpkgs.nixlore.dev>
References: <242531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242531/commits/4535fcd653bf5f88b95067f567ed46c3e96403f2
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/teamspeak/client.nix          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
index 6e14183ab9ec..c6284145607b 100644
--- a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
+++ b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
@@ -114,7 +114,7 @@ stdenv.mkDerivation rec {
       url = "https://www.teamspeak.com/en/privacy-and-terms/";
       free = false;
     };
-    maintainers = with maintainers; [ lhvwb lukegb ];
+    maintainers = with maintainers; [ lhvwb lukegb atemu ];
     platforms = [ "x86_64-linux" ];
   };
 }
