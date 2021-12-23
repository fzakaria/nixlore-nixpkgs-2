From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sagetex: etc
Date: Thu, 23 Dec 2021 09:53:44 +0000
Message-ID: <151876.patch.35fa5b5ee620@nixpkgs.nixlore.dev>
In-Reply-To: <151876@nixpkgs.nixlore.dev>
References: <151876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151876/commits/35fa5b5ee6208e18ffe3bfefec0e3e7a9d08a6d7
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Formatting.

Co-authored-by: Mauricio Collares <244239+collares@users.noreply.github.com>
---
 pkgs/misc/sagetex/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/sagetex/default.nix b/pkgs/misc/sagetex/default.nix
index 09064c2e74e3..a30f037d9c47 100644
--- a/pkgs/misc/sagetex/default.nix
+++ b/pkgs/misc/sagetex/default.nix
@@ -5,7 +5,7 @@
 }:
 
 stdenv.mkDerivation rec {
-  pname = "sagetex"; 
+  pname = "sagetex";
   version = "3.6";
   passthru.tlType = "run";
 
