From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] pkgs/shticker-book-unwritten: include version in store path
Date: Thu, 12 Aug 2021 06:40:27 +0000
Message-ID: <133591.patch.eec71c8dc9b4@nixpkgs.nixlore.dev>
In-Reply-To: <133591@nixpkgs.nixlore.dev>
References: <133591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133591/commits/eec71c8dc9b46fafcbba64c5f3ca23a3bfc96cd8
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/shticker-book-unwritten/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/shticker-book-unwritten/default.nix b/pkgs/games/shticker-book-unwritten/default.nix
index 7dbd5c257e89..c7537c3f3b0c 100644
--- a/pkgs/games/shticker-book-unwritten/default.nix
+++ b/pkgs/games/shticker-book-unwritten/default.nix
@@ -4,7 +4,7 @@ let
   shticker-book-unwritten-unwrapped = callPackage ./unwrapped.nix { };
 
 in buildFHSUserEnv {
-  name = "shticker_book_unwritten";
+  name = "shticker_book_unwritten-${shticker-book-unwritten-unwrapped.version}";
   targetPkgs = pkgs: with pkgs; [
       alsa-lib
       xorg.libX11
