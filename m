From: "Krutonium" <3945538+Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/applications/editors/oni2/default.nix
Date: Sat, 25 Mar 2023 17:28:29 +0000
Message-ID: <223107.patch.543747c9cfa9@nixpkgs.nixlore.dev>
In-Reply-To: <223107@nixpkgs.nixlore.dev>
References: <223107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223107/commits/543747c9cfa99e6c30dd7c6c886b8659a730f9cf
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gardanta Spirito <guardspirit@protonmail.com>
---
 pkgs/applications/editors/oni2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/oni2/default.nix b/pkgs/applications/editors/oni2/default.nix
index 68ec4bc6fddd..b2f191faa291 100644
--- a/pkgs/applications/editors/oni2/default.nix
+++ b/pkgs/applications/editors/oni2/default.nix
@@ -3,7 +3,7 @@
 let mkOni2 = callPackage ./common.nix { };
 in mkOni2 rec {
   variant = "oni2";
-  license = {
+  license = lib.licenses.mit;
     fullName = "MIT";
     url = "https://github.com/onivim/oni2/blob/master/LICENSE.md";
     free = true;
