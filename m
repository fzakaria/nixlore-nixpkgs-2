From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/tests/home-assistant: disable package tests
Date: Sun, 27 Jun 2021 17:32:33 +0000
Message-ID: <128447.patch.a4d120bf5b46@nixpkgs.nixlore.dev>
In-Reply-To: <128447@nixpkgs.nixlore.dev>
References: <128447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128447/commits/a4d120bf5b462db6d93e077242d2a3ca467f61f4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Martin Weinelt <hexa@darmstadt.ccc.de>
---
 nixos/tests/home-assistant.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/home-assistant.nix b/nixos/tests/home-assistant.nix
index f8f8e9fd183f..4813fe863bfa 100644
--- a/nixos/tests/home-assistant.nix
+++ b/nixos/tests/home-assistant.nix
@@ -24,7 +24,7 @@ in {
       inherit configDir;
       enable = true;
       # includes the package with all tests enabled
-      package = pkgs.home-assistant;
+      #package = pkgs.home-assistant;
       config = {
         homeassistant = {
           name = "Home";
