From: "Thilo Billerbeck" <thilo.billerbeck@officerent.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bun: 0.6.3 -> 0.6.4
Date: Sun, 28 May 2023 04:53:36 +0000
Message-ID: <234558.patch.49754eb06b4a@nixpkgs.nixlore.dev>
In-Reply-To: <234558@nixpkgs.nixlore.dev>
References: <234558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234558/commits/49754eb06b4a7f712c6a5d5b957c289565a4f899
X-GitHub-Login: thilobillerbeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/bun/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
index e89bdcdf1111..bde5415bd235 100644
--- a/pkgs/development/web/bun/default.nix
+++ b/pkgs/development/web/bun/default.nix
@@ -12,7 +12,7 @@
 }:
 
 stdenvNoCC.mkDerivation rec {
-  version = "0.6.3";
+  version = "0.6.4";
   pname = "bun";
 
   src = passthru.sources.${stdenvNoCC.hostPlatform.system} or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
@@ -33,19 +33,19 @@ stdenvNoCC.mkDerivation rec {
     sources = {
       "aarch64-darwin" = fetchurl {
         url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-darwin-aarch64.zip";
-        sha256 = "u2sgfejY9I6zjpo30H63Pf8FrnI9yzvKZKdVCEwuMJo=";
+        sha256 = "nLl18vwHXZsZrZJiQAMtfSXtCMYtuW7YNim/PHgD3z4=";
       };
       "aarch64-linux" = fetchurl {
         url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-linux-aarch64.zip";
-        sha256 = "fGq9m17WZ382UOROpAHUuk21mU1WhgmzQDUAb0RpGfo=";
+        sha256 = "OJF7g2L2qEc9y5cGxqsIbBkwZErKHkurx3iy1Q8/MVw=";
       };
       "x86_64-darwin" = fetchurl {
         url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-darwin-x64.zip";
-        sha256 = "npRAY3ffTDd5uOcHGoKksD5mDHPBqYAqxuuQKd4PC3Q=";
+        sha256 = "E/bNn0w9QZHE4zJyTR9iPgLekMMnAVelMFAamkbN9YA=";
       };
       "x86_64-linux" = fetchurl {
         url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-linux-x64.zip";
-        sha256 = "UBrNOjrK+40OlkiFT8d8oav/2ZSAaz0xWYCalGtahs8=";
+        sha256 = "P/SNxCRVWVL58UOKDxZ3PcDyVsCkIkMNlbTCtidg1QA=";
       };
     };
     updateScript = writeShellScript "update-bun" ''
