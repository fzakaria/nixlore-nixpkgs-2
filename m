From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claws-mail: 4.4.0 -> 4.4.1
Date: Sun, 13 Dec 2026 12:56:00 +0000
Message-ID: <601840.patch.9fa2e7f13bd6@nixpkgs.nixlore.dev>
In-Reply-To: <601840@nixpkgs.nixlore.dev>
References: <601840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601840/commits/9fa2e7f13bd6a1bfca3aa85d737c784750959b14
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cbde8ce3b05a60e4cfa0e9569d39f8addf3f8106)
---
 pkgs/by-name/cl/claws-mail/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/claws-mail/package.nix b/pkgs/by-name/cl/claws-mail/package.nix
index f078c748baf5..6c0f94872714 100644
--- a/pkgs/by-name/cl/claws-mail/package.nix
+++ b/pkgs/by-name/cl/claws-mail/package.nix
@@ -280,11 +280,11 @@ let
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
