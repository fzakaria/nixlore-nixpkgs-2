From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nspr: update passthru tests with firefox-esr-115
Date: Tue, 04 Jul 2023 14:08:28 +0000
Message-ID: <241495.patch.a1f29d5a55bd@nixpkgs.nixlore.dev>
In-Reply-To: <241495@nixpkgs.nixlore.dev>
References: <241495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241495/commits/a1f29d5a55bd7e0428f361e82a4c2a20a788f06e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also clean up releases we don't even have anymore.

(cherry picked from commit 1635aae3cd72cb83cfdc782e5966089ebb248b3e)
---
 pkgs/development/libraries/nspr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/nspr/default.nix b/pkgs/development/libraries/nspr/default.nix
index 7aa0b485bed0..7d8877c79ad1 100644
--- a/pkgs/development/libraries/nspr/default.nix
+++ b/pkgs/development/libraries/nspr/default.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   passthru.tests = {
-    inherit (nixosTests) firefox firefox-esr-91 firefox-esr-102;
+    inherit (nixosTests) firefox firefox-esr-102 firefox-esr-115;
   };
 
   meta = with lib; {
