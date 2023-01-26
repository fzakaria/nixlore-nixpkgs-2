From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] harfbuzz: broaden platforms
Date: Thu, 26 Jan 2023 11:19:58 +0000
Message-ID: <212763.patch.c5b8ba3891f7@nixpkgs.nixlore.dev>
In-Reply-To: <212763@nixpkgs.nixlore.dev>
References: <212763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212763/commits/c5b8ba3891f7fa870eea736b8a7279a823a28ff5
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds for FreeBSD.
---
 pkgs/development/libraries/harfbuzz/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
index c40450b4239f..e2b0697de59b 100644
--- a/pkgs/development/libraries/harfbuzz/default.nix
+++ b/pkgs/development/libraries/harfbuzz/default.nix
@@ -110,6 +110,6 @@ stdenv.mkDerivation rec {
     homepage = "https://harfbuzz.github.io/";
     maintainers = [ maintainers.eelco ];
     license = licenses.mit;
-    platforms = with platforms; linux ++ darwin;
+    platforms = platforms.unix;
   };
 }
