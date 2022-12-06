From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/misc/ea/default.nix
Date: Tue, 06 Dec 2022 16:26:39 +0000
Message-ID: <204816.patch.df3f4683c540@nixpkgs.nixlore.dev>
In-Reply-To: <204816@nixpkgs.nixlore.dev>
References: <204816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204816/commits/df3f4683c540b141815d4e6b4d042778a14c1d01
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ea/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/ea/default.nix b/pkgs/tools/misc/ea/default.nix
index 02b32f36feee..cbef6caebbbc 100644
--- a/pkgs/tools/misc/ea/default.nix
+++ b/pkgs/tools/misc/ea/default.nix
@@ -14,7 +14,7 @@ rustPlatform.buildRustPackage rec {
   cargoSha256 = "sha256-QNj24qKZFqG4QXG6rIFV2Y/BNPTXt7HaX7smsJRrdzg=";
 
   nativeBuildInputs = [ installShellFiles ];
-  buildInputs = lib.lists.optionals stdenv.isDarwin [
+  buildInputs = lib.optionals stdenv.isDarwin [
     libiconv
   ];
 
