From: "Ian Kerins" <ianskerins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nitter: update example configuration file URL
Date: Sun, 15 May 2022 17:12:51 +0000
Message-ID: <173168.patch.c61f05e6b078@nixpkgs.nixlore.dev>
In-Reply-To: <173168@nixpkgs.nixlore.dev>
References: <173168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173168/commits/c61f05e6b078c953e84a5530c2a3183c77484876
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was moved.
---
 nixos/modules/services/misc/nitter.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nitter.nix b/nixos/modules/services/misc/nitter.nix
index 97005c9d914f..5bf0e6bc0089 100644
--- a/nixos/modules/services/misc/nitter.nix
+++ b/nixos/modules/services/misc/nitter.nix
@@ -277,7 +277,7 @@ in
           Add settings here to override NixOS module generated settings.
 
           Check the official repository for the available settings:
-          https://github.com/zedeus/nitter/blob/master/nitter.conf
+          https://github.com/zedeus/nitter/blob/master/nitter.example.conf
         '';
       };
 
