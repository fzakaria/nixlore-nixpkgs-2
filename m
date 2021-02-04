From: "Armijn Hemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/filesystems/e2tools/default.nix
Date: Thu, 04 Feb 2021 20:15:40 +0000
Message-ID: <111955.patch.eaa3ead56b38@nixpkgs.nixlore.dev>
In-Reply-To: <111955@nixpkgs.nixlore.dev>
References: <111955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111955/commits/eaa3ead56b389b09920dfa312f82ac394f52c885
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Eelco Dolstra <edolstra@gmail.com>
---
 pkgs/tools/filesystems/e2tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/e2tools/default.nix b/pkgs/tools/filesystems/e2tools/default.nix
index 454d891bab2c..d448b0f67b5f 100644
--- a/pkgs/tools/filesystems/e2tools/default.nix
+++ b/pkgs/tools/filesystems/e2tools/default.nix
@@ -4,7 +4,7 @@ stdenv.mkDerivation rec {
   pname = "e2tools";
   version = "0.1.0";
 
-src = fetchFromGitHub {
+  src = fetchFromGitHub {
     owner = "e2tools";
     repo = "e2tools";
     rev = "6ee7c2d9015dce7b90c3388096602e307e3bd790";
