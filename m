From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dt: fix tests
Date: Thu, 10 Aug 2023 17:49:32 +0000
Message-ID: <248389.patch.fd58b051d33e@nixpkgs.nixlore.dev>
In-Reply-To: <248389@nixpkgs.nixlore.dev>
References: <248389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248389/commits/fd58b051d33edad0aea1dbbed67bcd11400bcab1
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/dt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/dt/default.nix b/pkgs/tools/text/dt/default.nix
index dfe820a6f6cf..be5a00f3613f 100644
--- a/pkgs/tools/text/dt/default.nix
+++ b/pkgs/tools/text/dt/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ zig_0_11.hook ];
 
-  passthru.tests.version = testers.testVersion { package = finalAttrs.dt; };
+  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
 
   meta = {
     homepage = "https://dt.plumbing";
