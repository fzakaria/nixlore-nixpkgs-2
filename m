From: "Oleksii Filonenko" <brightone@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lemmeknow: add Br1ght0ne to maintainers
Date: Thu, 20 Oct 2022 17:44:47 +0000
Message-ID: <196953.patch.ff443bc6e76a@nixpkgs.nixlore.dev>
In-Reply-To: <196953@nixpkgs.nixlore.dev>
References: <196953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196953/commits/ff443bc6e76ad767b41fc7138d6f9754ad583465
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/lemmeknow/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/lemmeknow/default.nix b/pkgs/tools/misc/lemmeknow/default.nix
index 18d81a57c363..ccb80e247ff6 100644
--- a/pkgs/tools/misc/lemmeknow/default.nix
+++ b/pkgs/tools/misc/lemmeknow/default.nix
@@ -15,6 +15,6 @@ rustPlatform.buildRustPackage rec {
     description = "A tool to identify anything";
     homepage = "https://github.com/swanandx/lemmeknow";
     license = licenses.mit;
-    maintainers = with maintainers; [ figsoda ];
+    maintainers = with maintainers; [ figsoda Br1ght0ne ];
   };
 }
