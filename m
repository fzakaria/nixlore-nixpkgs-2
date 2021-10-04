From: =?utf-8?q?Merlin_G=C3=B6ttlinger?= <megoettlinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Mon, 04 Oct 2021 08:48:21 +0000
Message-ID: <140458.patch.476b094f2998@nixpkgs.nixlore.dev>
In-Reply-To: <140458@nixpkgs.nixlore.dev>
References: <140458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140458/commits/476b094f2998b2364e5116060d88abad491fc78e
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/typos/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/typos/default.nix b/pkgs/development/tools/typos/default.nix
index a30e93a08372..5ddfb418432f 100644
--- a/pkgs/development/tools/typos/default.nix
+++ b/pkgs/development/tools/typos/default.nix
@@ -8,15 +8,15 @@ rustPlatform.buildRustPackage rec {
     owner = "crate-ci";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256:10ydsp77v4kf1qsq5wyc02iyfsdy0rpcyxycp2lqz9qy3g3ih7vm";
+    sha256 = "10ydsp77v4kf1qsq5wyc02iyfsdy0rpcyxycp2lqz9qy3g3ih7vm";
   };
 
-  cargoSha256 = "sha256:1i6999nmg4pahpp4fz4qm4rx8iixa13zjwlhyixwjwbag1w8l3gp";
+  cargoSha256 = "1i6999nmg4pahpp4fz4qm4rx8iixa13zjwlhyixwjwbag1w8l3gp";
 
   meta = with lib; {
     description = "Source code spell checker";
-    homepage = "https://https://github.com/crate-ci/typos/";
-    license = [ licenses.asl20 licenses.mit ]; # dual licensed
+    homepage = "https://github.com/crate-ci/typos/";
+    license = with licenses; [ asl20 /* or */ mit ];
     maintainers = [ maintainers.mgttlinger ];
   };
 }
