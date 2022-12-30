From: "Hadi" <hadilashkari@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] androidenv: Fix we are using 2 spaces to intend nix code in
Date: Fri, 30 Dec 2022 17:07:30 +0000
Message-ID: <208380.patch.d1a1f2fa06fa@nixpkgs.nixlore.dev>
In-Reply-To: <208380@nixpkgs.nixlore.dev>
References: <208380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208380/commits/d1a1f2fa06fac055a57b28f3e15db7f8a793574c
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see: https://github.com/NixOS/nixpkgs/pull/208137#discussion_r1059518929
---
 pkgs/development/mobile/androidenv/examples/shell.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/examples/shell.nix b/pkgs/development/mobile/androidenv/examples/shell.nix
index 44db11375ff8..36c3d4da0c8e 100644
--- a/pkgs/development/mobile/androidenv/examples/shell.nix
+++ b/pkgs/development/mobile/androidenv/examples/shell.nix
@@ -7,13 +7,13 @@
     sha256 = "1wg61h4gndm3vcprdcg7rc4s1v3jkm5xd7lw8r2f67w502y94gcy";
   }),
   pkgs ? import nixpkgsSource {
-      config.allowUnfree = true;
+    config.allowUnfree = true;
   },
   */
 
   # If you want to use the in-tree version of nixpkgs:
   pkgs ? import ../../../../.. {
-      config.allowUnfree = true;
+    config.allowUnfree = true;
   },
 
   config ? pkgs.config
