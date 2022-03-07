From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.keycloak: replace libtidy with html-tidy
Date: Mon, 07 Mar 2022 19:18:48 +0000
Message-ID: <163195.patch.1e3754b78043@nixpkgs.nixlore.dev>
In-Reply-To: <163195@nixpkgs.nixlore.dev>
References: <163195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163195/commits/1e3754b78043373ad596e222432879184514ca9f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up of cc700ad55b3fc4bc257826b3167c3a1247b50a5b.

(cherry picked from commit 0334498c74e97409ec7ab730aa61e821bf675cac)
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
