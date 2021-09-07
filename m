From: "Arthur Gautier" <baloo@superbaloo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openssl: openssl3 is published under Apache License v2.0
Date: Tue, 07 Sep 2021 17:02:55 +0000
Message-ID: <137004.patch.613a0bffcdc5@nixpkgs.nixlore.dev>
In-Reply-To: <137004@nixpkgs.nixlore.dev>
References: <137004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137004/commits/613a0bffcdc5189ef53ef2c4ed5550d9ac362f48
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Arthur Gautier <baloo@superbaloo.net>
---
 pkgs/development/libraries/openssl/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index bdc7f17fcd7e..cc5b131b6fd1 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -222,5 +222,9 @@ in {
     ];
 
     withDocs = true;
+
+    extraMeta = with lib; {
+      license = licenses.asl20;
+    };
   };
 }
