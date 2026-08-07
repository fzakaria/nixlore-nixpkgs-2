From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] doona: fix version date
Date: Fri, 07 Aug 2026 01:25:56 +0000
Message-ID: <550063.patch.eb05c849ddb1@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/eb05c849ddb19c2b2acf29114f158bc88ad7c926
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260807012556.XC8lP6kdadzKFB8GtM0mw4dk7bcd2rdRI6YYnxDxkog@z>

https://github.com/wireghoul/doona/commit/master was made at 2022-02-17
---
 pkgs/by-name/do/doona/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/doona/package.nix b/pkgs/by-name/do/doona/package.nix
index 24ee22f557e7..9f621dba14a1 100644
--- a/pkgs/by-name/do/doona/package.nix
+++ b/pkgs/by-name/do/doona/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "doona";
-  version = "0-unstable-2019-03-08";
+  version = "0-unstable-2022-02-17";
 
   src = fetchFromGitHub {
     owner = "wireghoul";
