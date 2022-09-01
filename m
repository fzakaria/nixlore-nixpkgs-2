From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/misc/cyberchef/default.nix
Date: Thu, 01 Sep 2022 10:18:56 +0000
Message-ID: <189242.patch.5e272c377df1@nixpkgs.nixlore.dev>
In-Reply-To: <189242@nixpkgs.nixlore.dev>
References: <189242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189242/commits/5e272c377df194356971f901581c89e6d2377a47
X-GitHub-Login: sebastianblunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/cyberchef/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/misc/cyberchef/default.nix b/pkgs/tools/misc/cyberchef/default.nix
index bc7976497299..62fc97171a3c 100644
--- a/pkgs/tools/misc/cyberchef/default.nix
+++ b/pkgs/tools/misc/cyberchef/default.nix
@@ -22,5 +22,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ sebastianblunt ];
     license = licenses.asl20;
   };
-
 }
