From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claws-mail: 4.4.0 -> 4.4.1
Date: Sun, 13 Dec 2026 12:55:52 +0000
Message-ID: <601839.patch.34cada1fe621@nixpkgs.nixlore.dev>
In-Reply-To: <601839@nixpkgs.nixlore.dev>
References: <601839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601839/commits/34cada1fe6210c8524cd53bea748e3edbc87fab2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cbde8ce3b05a60e4cfa0e9569d39f8addf3f8106)
---
 pkgs/by-name/cl/claws-mail/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/claws-mail/package.nix b/pkgs/by-name/cl/claws-mail/package.nix
index ec458e47c380..f71727c572fd 100644
--- a/pkgs/by-name/cl/claws-mail/package.nix
+++ b/pkgs/by-name/cl/claws-mail/package.nix
@@ -275,11 +275,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "claws-mail";
-  version = "4.4.0";
+  version = "4.4.1";
 
   src = fetchurl {
     url = "https://claws-mail.org/download.php?file=releases/claws-mail-${finalAttrs.version}.tar.xz";
-    hash = "sha256-A+BUnV8PzXpZgEGGUkEF0F67XlNNQqS4apqQ9ynKJVs=";
+    hash = "sha256-gOyooHl6FRKIqEVxbWHd/0O1OFr+eYkUDX7WERKJrVI=";
   };
 
   outputs = [
