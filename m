From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teamspeak_client: set mainProgram
Date: Tue, 01 Aug 2023 13:49:20 +0000
Message-ID: <246574.patch.e6254d8087fd@nixpkgs.nixlore.dev>
In-Reply-To: <246574@nixpkgs.nixlore.dev>
References: <246574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246574/commits/e6254d8087fdba4384260c3cac57f16232306cee
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../networking/instant-messengers/teamspeak/client.nix           | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
index d4c5b18c5cd1..540555b412ab 100644
--- a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
+++ b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
@@ -115,6 +115,7 @@ stdenv.mkDerivation rec {
       free = false;
     };
     maintainers = with maintainers; [ lhvwb lukegb atemu ];
+    mainProgram = "ts3client";
     platforms = [ "x86_64-linux" ];
   };
 }
