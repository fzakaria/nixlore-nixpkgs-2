From: "Thomas Wu" <ixnij.wu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinyscheme: add aarch64-darwin to badplatforms
Date: Sat, 27 Nov 2021 06:53:20 +0000
Message-ID: <147570.patch.f104c1434bb9@nixpkgs.nixlore.dev>
In-Reply-To: <147570@nixpkgs.nixlore.dev>
References: <147570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147570/commits/f104c1434bb9458da9b49c0c9a7066c8e3d967c3
X-GitHub-Login: ixnij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tinyscheme is not supported for aarch64-darwin
---
 pkgs/development/interpreters/tinyscheme/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/tinyscheme/default.nix b/pkgs/development/interpreters/tinyscheme/default.nix
index 3d4cfea465a6..0590062b3a4b 100644
--- a/pkgs/development/interpreters/tinyscheme/default.nix
+++ b/pkgs/development/interpreters/tinyscheme/default.nix
@@ -29,5 +29,6 @@ stdenv.mkDerivation rec {
     license = licenses.bsdOriginal;
     maintainers = [ maintainers.ebzzry ];
     platforms = platforms.unix;
+    badPlatforms = [ "aarch64-darwin" ];
   };
 }
