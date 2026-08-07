From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] mop: fix version date
Date: Fri, 07 Aug 2026 01:26:24 +0000
Message-ID: <550063.patch.4e9ede147d77@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/4e9ede147d7798b7cb0fb831d81628a22a815d2c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mop-tracker/mop/commit/64f37500a195d9c4e01eb3a97199b00515e9fd7a was made at 2025-08-17
---
 pkgs/by-name/mo/mop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/mop/package.nix b/pkgs/by-name/mo/mop/package.nix
index b755479797d8..adee0a01b80f 100644
--- a/pkgs/by-name/mo/mop/package.nix
+++ b/pkgs/by-name/mo/mop/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule {
   pname = "mop";
-  version = "0-unstable-2025-12-20";
+  version = "0-unstable-2025-08-17";
 
   src = fetchFromGitHub {
     owner = "mop-tracker";
