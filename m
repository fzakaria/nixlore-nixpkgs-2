From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] katago: 1.6.1 -> 1.7.0
Date: Sat, 12 Dec 2020 06:03:40 +0000
Message-ID: <106709.patch.e8caf17c8c0b@nixpkgs.nixlore.dev>
In-Reply-To: <106709@nixpkgs.nixlore.dev>
References: <106709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106709/commits/e8caf17c8c0bfafc6d31805cb6b8ad7339034758
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/katago/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/katago/default.nix b/pkgs/games/katago/default.nix
index 0f9e4b8d67a8..09da9dd3af8f 100644
--- a/pkgs/games/katago/default.nix
+++ b/pkgs/games/katago/default.nix
@@ -44,13 +44,13 @@ let
 
 in env.mkDerivation rec {
   pname = "katago";
-  version = "1.6.1";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "lightvector";
     repo = "katago";
     rev = "v${version}";
-    sha256 = "030ff9prnvpadgcb4x4hx6b6ggg10bwqcj8vd8nwrdz9sjq67yf7";
+    sha256 = "0anilhg9sw7qcc8fgifdrzlsxb7x7a4gjg6v35psiflk9x1shr22";
   };
 
   nativeBuildInputs = [
