From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bun: drop meta.sourceProvenance
Date: Sat, 09 Jul 2022 22:28:15 +0000
Message-ID: <180900.patch.5195c8446f8e@nixpkgs.nixlore.dev>
In-Reply-To: <180900@nixpkgs.nixlore.dev>
References: <180900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180900/commits/5195c8446f8e74c8f99292c4a197c63cd06bfc3c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/bun/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
index 04124379b147..29cd175392aa 100644
--- a/pkgs/development/web/bun/default.nix
+++ b/pkgs/development/web/bun/default.nix
@@ -47,7 +47,6 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://bun.sh";
     changelog = "https://github.com/Jarred-Sumner/bun/releases/tag/bun-v${version}";
     description = "Incredibly fast JavaScript runtime, bundler, transpiler and package manager – all in one";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     longDescription = ''
       All in one fast & easy-to-use tool. Instead of 1,000 node_modules for development, you only need bun.
     '';
