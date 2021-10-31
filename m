From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] lib/modules: Fix import* comments
Date: Sun, 31 Oct 2021 18:16:05 +0000
Message-ID: <144022.patch.541ce53a3bfa@nixpkgs.nixlore.dev>
In-Reply-To: <144022@nixpkgs.nixlore.dev>
References: <144022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144022/commits/541ce53a3bfa9c769ce4aa755d1c452cb3bdc2dd
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very confusing otherwise.
---
 lib/modules.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index fd90c51b9425..99f51d22dcd1 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -947,7 +947,7 @@ rec {
 
   /* Use this function to import a JSON file as NixOS configuration.
 
-     importJSON -> path -> attrs
+     modules.importJSON :: path -> attrs
   */
   importJSON = file: {
     _file = file;
@@ -956,7 +956,7 @@ rec {
 
   /* Use this function to import a TOML file as NixOS configuration.
 
-     importTOML -> path -> attrs
+     modules.importTOML :: path -> attrs
   */
   importTOML = file: {
     _file = file;
