From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.keycloak: replace libtidy with html-tidy
Date: Sun, 27 Feb 2022 15:57:13 +0000
Message-ID: <162095.patch.0334498c74e9@nixpkgs.nixlore.dev>
In-Reply-To: <162095@nixpkgs.nixlore.dev>
References: <162095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162095/commits/0334498c74e97409ec7ab730aa61e821bf675cac
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up of cc700ad55b3fc4bc257826b3167c3a1247b50a5b.
---
 nixos/tests/keycloak.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/keycloak.nix b/nixos/tests/keycloak.nix
index 1be3fed6acc9..6367ed808e06 100644
--- a/nixos/tests/keycloak.nix
+++ b/nixos/tests/keycloak.nix
@@ -40,7 +40,7 @@ let
 
           environment.systemPackages = with pkgs; [
             xmlstarlet
-            libtidy
+            html-tidy
             jq
           ];
         };
