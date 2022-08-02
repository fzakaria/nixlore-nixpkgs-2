From: "Benjamin Grosse" <ste3ls@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Apply suggestions from code review
Date: Tue, 02 Aug 2022 08:02:14 +0000
Message-ID: <184768.patch.309a71c19492@nixpkgs.nixlore.dev>
In-Reply-To: <184768@nixpkgs.nixlore.dev>
References: <184768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184768/commits/309a71c19492d51b4ab5551c7b9c57510812d606
X-GitHub-Login: benjajaja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/by-name/pi/pista/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pista/package.nix b/pkgs/by-name/pi/pista/package.nix
index a6bd77be0843..c34f1fc9378c 100644
--- a/pkgs/by-name/pi/pista/package.nix
+++ b/pkgs/by-name/pi/pista/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "pista";
-  version = "unstable-2023-02-20";
+  version = "0.1.5-unstable-2023-02-20";
 
   src = fetchFromGitHub {
     owner = "oppiliappan";
@@ -19,7 +19,7 @@ rustPlatform.buildRustPackage rec {
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-ADollmF60nJN8tnOZRCi755enFhf6A6M/1xqow9z110=";
+  cargoHash = "sha256-Wforq2PHruQPFFLIiXzhulh+pZen6fFCfTktHJgt+Vw=";
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     zlib
