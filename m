From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cointop: 1.6.8 -> 1.6.9
Date: Wed, 20 Oct 2021 17:26:21 +0000
Message-ID: <142390.patch.8ab54ccb6e56@nixpkgs.nixlore.dev>
In-Reply-To: <142390@nixpkgs.nixlore.dev>
References: <142390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142390/commits/8ab54ccb6e565462da604d1d47d9b02b63de2ef7
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/applications/misc/cointop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/cointop/default.nix b/pkgs/applications/misc/cointop/default.nix
index 623c6ce4f1b5..9d5d014fe794 100644
--- a/pkgs/applications/misc/cointop/default.nix
+++ b/pkgs/applications/misc/cointop/default.nix
@@ -2,13 +2,13 @@
 
 buildGoPackage rec {
   pname = "cointop";
-  version = "1.6.8";
+  version = "1.6.9";
 
   src = fetchFromGitHub {
     owner = "miguelmota";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-uENfTj+pJjX4t+yrd7zrn3LHRbJJSZFCN1N6Ce47wcE=";
+    sha256 = "1qxx6li9x72gkq0x79w49s4zmiq6kw88lr49d1g6ah1jyrwvvnc5";
   };
 
   goPackagePath = "github.com/miguelmota/cointop";
