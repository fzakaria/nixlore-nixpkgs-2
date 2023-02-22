From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fizz: 2023.02.13.00 -> 2023.02.20.00
Date: Wed, 22 Feb 2023 06:41:19 +0000
Message-ID: <217633.patch.bee6421d79b1@nixpkgs.nixlore.dev>
In-Reply-To: <217633@nixpkgs.nixlore.dev>
References: <217633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217633/commits/bee6421d79b12e3e423fb2a89ba44e8d13d45a40
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fizz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/fizz/default.nix b/pkgs/development/libraries/fizz/default.nix
index 5733fd2b275d..182f4fba56e3 100644
--- a/pkgs/development/libraries/fizz/default.nix
+++ b/pkgs/development/libraries/fizz/default.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation rec {
   pname = "fizz";
-  version = "2023.02.13.00";
+  version = "2023.02.20.00";
 
   src = fetchFromGitHub {
     owner = "facebookincubator";
     repo = "fizz";
     rev = "v${version}";
-    sha256 = "sha256-E7gyj+Yt4NINDJ3sYZ78Rq5PJVf/NiAmo+NpuFc3kH8=";
+    hash = "sha256-qgp0E/xCbvMIndwUkqsvZuFY7333NviOkljqiMOhKtw=";
   };
 
   nativeBuildInputs = [ cmake ];
