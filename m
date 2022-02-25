From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/misc/ttchat/default.nix
Date: Fri, 25 Feb 2022 17:13:28 +0000
Message-ID: <161861.patch.5b25c2c2f8ed@nixpkgs.nixlore.dev>
In-Reply-To: <161861@nixpkgs.nixlore.dev>
References: <161861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161861/commits/5b25c2c2f8edde5e6e72e12a3b1c0b4f27990b07
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ttchat/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/misc/ttchat/default.nix b/pkgs/tools/misc/ttchat/default.nix
index 39b4010a5a1c..c88f4098b768 100644
--- a/pkgs/tools/misc/ttchat/default.nix
+++ b/pkgs/tools/misc/ttchat/default.nix
@@ -20,5 +20,4 @@ buildGoModule rec {
     platforms = platforms.linux;
     maintainers = with maintainers; [ wolfangaukang ];
   };
-
 }
