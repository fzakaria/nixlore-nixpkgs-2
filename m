From: "ydlr" <ydlr@ydlr.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mix2nix: 0.1.4 -> 0.1.5
Date: Tue, 13 Sep 2022 02:58:59 +0000
Message-ID: <191004.patch.68bbca626e52@nixpkgs.nixlore.dev>
In-Reply-To: <191004@nixpkgs.nixlore.dev>
References: <191004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191004/commits/68bbca626e52cfc7816f0ff8c3ffddd9f5130d04
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/mix2nix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/mix2nix/default.nix b/pkgs/development/tools/mix2nix/default.nix
index 21520d9dbe3d..80ec10ce44ea 100644
--- a/pkgs/development/tools/mix2nix/default.nix
+++ b/pkgs/development/tools/mix2nix/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "mix2nix";
-  version = "0.1.4";
+  version = "0.1.5";
 
   src = fetchFromGitHub {
     owner = "ydlr";
     repo = "mix2nix";
     rev = version;
-    sha256 = "0q4yq8glrdj72j7b9xnwb6j3cli3cccimh9sb7acb4npaiivvf69";
+    sha256 = "0flsw8r4x27qxyrlazzjmjq3zkkppgw9krcdcqj7wbq06r2dck3q";
   };
 
   nativeBuildInputs = [ elixir ];
