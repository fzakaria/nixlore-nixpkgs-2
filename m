From: "Felipe Silva" <hey@felipeqq2.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beets: add main program
Date: Mon, 14 Aug 2023 00:46:38 +0000
Message-ID: <249004.patch.eed5548ddb03@nixpkgs.nixlore.dev>
In-Reply-To: <249004@nixpkgs.nixlore.dev>
References: <249004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249004/commits/eed5548ddb036bf9d7c878b35f1d03246e481d11
X-GitHub-Login: felipeqq2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
index 4c8f5ae80895..440606bdd836 100644
--- a/pkgs/tools/audio/beets/common.nix
+++ b/pkgs/tools/audio/beets/common.nix
@@ -181,5 +181,6 @@ EOF
     license = licenses.mit;
     maintainers = with maintainers; [ aszlig doronbehar lovesegfault pjones ];
     platforms = platforms.linux;
+    mainProgram = "beet";
   };
 }
