From: =?utf-8?q?K=C3=A9vin_Unger?= <kevin.unger@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cockatrice: 2.8.0 -> 2.8.1-beta
Date: Fri, 12 Mar 2021 20:54:04 +0000
Message-ID: <116100.patch.fb3f9b8749ea@nixpkgs.nixlore.dev>
In-Reply-To: <116100@nixpkgs.nixlore.dev>
References: <116100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116100/commits/fb3f9b8749ea2a5f56f54a1dc0e8ce82f7e49a39
X-GitHub-Login: kevung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cockatrice/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/cockatrice/default.nix b/pkgs/games/cockatrice/default.nix
index cb51489de9c1..282d2e920b51 100644
--- a/pkgs/games/cockatrice/default.nix
+++ b/pkgs/games/cockatrice/default.nix
@@ -4,7 +4,7 @@
 
 mkDerivation rec {
   pname = "cockatrice";
-  version = "2021-01-26-Release-2.8.0";
+  version = "2021-02-03-Development-2.8.1-beta";
 
   src = fetchFromGitHub {
     owner = "Cockatrice";
