From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/misc/ea/default.nix
Date: Tue, 13 Dec 2022 16:29:40 +0000
Message-ID: <205936.patch.ab571a5e2f53@nixpkgs.nixlore.dev>
In-Reply-To: <205936@nixpkgs.nixlore.dev>
References: <205936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205936/commits/ab571a5e2f532d35aac4383b4f858612dc70ca7f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit df3f4683c540b141815d4e6b4d042778a14c1d01)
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
 
