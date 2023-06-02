From: "Yueh-Shun Li" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: fix nix-doc variable "Type" in comment
Date: Fri, 02 Jun 2023 16:55:11 +0000
Message-ID: <235625.patch.96cccdd56f51@nixpkgs.nixlore.dev>
In-Reply-To: <235625@nixpkgs.nixlore.dev>
References: <235625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235625/commits/96cccdd56f510692e4b16c85a4bdba0021f614dd
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix documentation of lib.trivial.importJSON and lib.trivial.importTOML
---
 lib/trivial.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index 26e4b32400f2..1f5609370257 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -307,14 +307,14 @@ rec {
 
   /* Reads a JSON file.
 
-     Type :: path -> any
+     Type: importJSON :: path -> any
   */
   importJSON = path:
     builtins.fromJSON (builtins.readFile path);
 
   /* Reads a TOML file.
 
-     Type :: path -> any
+     Type: importTOML :: path -> any
   */
   importTOML = path:
     builtins.fromTOML (builtins.readFile path);
