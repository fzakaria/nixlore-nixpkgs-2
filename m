From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] wally-cli: remove goPackagePath
Date: Thu, 17 Dec 2020 06:42:03 +0000
Message-ID: <107085.patch.fe11b54f7f65@nixpkgs.nixlore.dev>
In-Reply-To: <107085@nixpkgs.nixlore.dev>
References: <107085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107085/commits/fe11b54f7f6520b0cf1dcf0e2e0dd27a8db99f8b
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/wally-cli/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/wally-cli/default.nix b/pkgs/development/tools/wally-cli/default.nix
index ffa666468595..4c843d04b8cf 100644
--- a/pkgs/development/tools/wally-cli/default.nix
+++ b/pkgs/development/tools/wally-cli/default.nix
@@ -4,7 +4,6 @@ buildGoModule rec {
   pname = "wally-cli";
   version = "2.0.0";
 
-  goPackagePath = "github.com/zsa/wally-cli";
   subPackages = [ "." ];
 
   nativeBuildInputs = [ pkg-config ];
