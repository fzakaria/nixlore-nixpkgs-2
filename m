From: "Roberto Di Remigio" <robertodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/libraries/doctest/default.nix
Date: Thu, 17 Mar 2022 13:53:52 +0000
Message-ID: <164599.patch.fd9d9347b72a@nixpkgs.nixlore.dev>
In-Reply-To: <164599@nixpkgs.nixlore.dev>
References: <164599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164599/commits/fd9d9347b72a46b4cada62f97d6d89e301c408a9
X-GitHub-Login: robertodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Lassulus <github@lassul.us>
---
 pkgs/development/libraries/doctest/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/doctest/default.nix b/pkgs/development/libraries/doctest/default.nix
index 532658dcba68..360c643f5233 100644
--- a/pkgs/development/libraries/doctest/default.nix
+++ b/pkgs/development/libraries/doctest/default.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "doctest";
     repo = "doctest";
-    rev = version;
+    rev = "v${version}";
     sha256 = "sha256-/4lyCQZHsa32ozes5MJ0JZpQ99MECRlgFeSzN/Zs/BQ=";
   };
 
