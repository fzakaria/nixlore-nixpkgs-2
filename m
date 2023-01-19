From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] go-swagger: fix lint issue
Date: Thu, 19 Jan 2023 04:58:03 +0000
Message-ID: <211522.patch.304639a052d1@nixpkgs.nixlore.dev>
In-Reply-To: <211522@nixpkgs.nixlore.dev>
References: <211522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211522/commits/304639a052d153659cf859da8bec8c349cb70d11
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/go-swagger/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/go-swagger/default.nix b/pkgs/development/tools/go-swagger/default.nix
index 842e860c8c96..bd4411ad768c 100644
--- a/pkgs/development/tools/go-swagger/default.nix
+++ b/pkgs/development/tools/go-swagger/default.nix
@@ -1,4 +1,4 @@
-{ lib 
+{ lib
 , buildGoModule
 , fetchFromGitHub
 }:
