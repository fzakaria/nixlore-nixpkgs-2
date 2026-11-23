From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] balena-compose-parser: 1.1.0 -> 1.5.0
Date: Mon, 23 Nov 2026 08:52:50 +0000
Message-ID: <592025.patch.bd188f539d1d@nixpkgs.nixlore.dev>
In-Reply-To: <592025@nixpkgs.nixlore.dev>
References: <592025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592025/commits/bd188f539d1d511fa04918b86d5b050d1aae47dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/balena-compose-parser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/balena-compose-parser/package.nix b/pkgs/by-name/ba/balena-compose-parser/package.nix
index 28f633801614..cf197a264da1 100644
--- a/pkgs/by-name/ba/balena-compose-parser/package.nix
+++ b/pkgs/by-name/ba/balena-compose-parser/package.nix
@@ -6,13 +6,13 @@
 buildGoModule rec {
   __structuredAttrs = true;
   pname = "balena-compose-parser";
-  version = "1.1.0";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "balena-io-modules";
     repo = "balena-compose-parser";
     rev = "v${version}";
-    hash = "sha256-q7zwJRvjZLzweXGavjxflX6PV7vJqc1c+ZFmsKj5iwg=";
+    hash = "sha256-qMlf7rLIIXb12qhmrdChN9iZD0KTDvMGPrdlKD1Xl6w=";
   };
 
   modRoot = "lib";
