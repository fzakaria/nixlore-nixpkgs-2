From: "IogaMaster" <iogamastercode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Change nufmt to unstable-2023-09-25
Date: Mon, 25 Sep 2023 17:41:29 +0000
Message-ID: <257297.patch.da5f685b7b2b@nixpkgs.nixlore.dev>
In-Reply-To: <257297@nixpkgs.nixlore.dev>
References: <257297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257297/commits/da5f685b7b2b3c22647b48be24f817a4b20af1a9
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/nufmt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/nufmt/default.nix b/pkgs/development/tools/nufmt/default.nix
index 8ab35d04a55e..021bfede8a93 100644
--- a/pkgs/development/tools/nufmt/default.nix
+++ b/pkgs/development/tools/nufmt/default.nix
@@ -6,7 +6,7 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "nufmt";
-  version = "0.1.0";
+  version = "unstable-2023-09-25";
 
   src = fetchFromGitHub {
     owner = "nushell";
