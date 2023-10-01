From: "mirrorwitch" <146672255+mirrorwitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] add mainProgram
Date: Sun, 01 Oct 2023 21:10:10 +0000
Message-ID: <258479.patch.3985a6bd7cd0@nixpkgs.nixlore.dev>
In-Reply-To: <258479@nixpkgs.nixlore.dev>
References: <258479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258479/commits/3985a6bd7cd0d29aa184994fee4121d1697d457c
X-GitHub-Login: mirrorwitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Donovan Glover <donovan@dglover.co>
---
 pkgs/tools/misc/lolcat-rs/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/lolcat-rs/default.nix b/pkgs/tools/misc/lolcat-rs/default.nix
index 3b2e18fde1e2..6b583b8f86be 100644
--- a/pkgs/tools/misc/lolcat-rs/default.nix
+++ b/pkgs/tools/misc/lolcat-rs/default.nix
@@ -17,5 +17,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/ur0/lolcat";
     license = licenses.mit;
     maintainers = with maintainers; [ mirrorwitch ];
+    mainProgram = "lolcat";
   };
 }
