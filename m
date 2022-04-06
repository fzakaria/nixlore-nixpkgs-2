From: "Valentin Gagarin" <valentin@fricklerhandwerk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] reorder inputs
Date: Wed, 06 Apr 2022 08:25:32 +0000
Message-ID: <167497.patch.7d184531ad18@nixpkgs.nixlore.dev>
In-Reply-To: <167497@nixpkgs.nixlore.dev>
References: <167497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167497/commits/7d184531ad180e33b4bc6f35b31ea1aa1d69513a
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/backup/sigtop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/backup/sigtop/default.nix b/pkgs/tools/backup/sigtop/default.nix
index 1dfdff7c9331..896c6c92894d 100644
--- a/pkgs/tools/backup/sigtop/default.nix
+++ b/pkgs/tools/backup/sigtop/default.nix
@@ -12,10 +12,10 @@ stdenv.mkDerivation {
     sha256 = "1gmxyjx7kbr2n33aq84ipa2pfhrdw7v7ggz01qd54nqyvp8hdbzs";
   };
 
-  buildInputs = [ openssl ];
-
   nativeBuildInputs = [ pkg-config ];
 
+  buildInputs = [ openssl ];
+
   makeFlags = [
     "PREFIX=\${out}"
   ];
