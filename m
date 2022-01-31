From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stylua: 0.11.3 -> 0.12.1
Date: Mon, 31 Jan 2022 00:31:13 +0000
Message-ID: <157464.patch.ec12e160c42a@nixpkgs.nixlore.dev>
In-Reply-To: <157464@nixpkgs.nixlore.dev>
References: <157464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157464/commits/ec12e160c42a24d460e2efc97c728a09c5fae152
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/JohnnyMorganz/StyLua/releases/tag/v0.12.0
https://github.com/JohnnyMorganz/StyLua/releases/tag/v0.12.1
---
 pkgs/development/tools/stylua/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/stylua/default.nix b/pkgs/development/tools/stylua/default.nix
index 752803ee05c2..cb15bdfd3e5b 100644
--- a/pkgs/development/tools/stylua/default.nix
+++ b/pkgs/development/tools/stylua/default.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "stylua";
-  version = "0.11.3";
+  version = "0.12.1";
 
   src = fetchFromGitHub {
     owner = "johnnymorganz";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-9V8vuFfyEdSzOG3Azk/e55N+Oh1VtMgcM+/PEMwJ6DI=";
+    sha256 = "sha256-LmmOaxB7UNQQUFBYN5wNZYt9xH5wDrBbtB9QOCb3suQ=";
   };
 
-  cargoSha256 = "sha256-PrZojkObidzzVv6KwFtI1QUGj5UB5TiMmzdBKq45Ci4=";
+  cargoSha256 = "sha256-Schaiu9XnkEfjY6D8ZT7dtCf8UN58zQ6256xeOWBi5M=";
 
   buildFeatures = lib.optional lua52Support "lua52"
     ++ lib.optional luauSupport "luau";
