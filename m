From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] deno: 1.20.5 -> 1.20.6
Date: Fri, 15 Apr 2022 02:15:14 +0000
Message-ID: <168740.patch.1ae452ca7535@nixpkgs.nixlore.dev>
In-Reply-To: <168740@nixpkgs.nixlore.dev>
References: <168740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168740/commits/1ae452ca7535c35c6d8011af0c09b895ab9df01b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/deno/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/web/deno/default.nix b/pkgs/development/web/deno/default.nix
index 1bcb1f4fc60b..1e49c9e1ecb1 100644
--- a/pkgs/development/web/deno/default.nix
+++ b/pkgs/development/web/deno/default.nix
@@ -17,15 +17,15 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "deno";
-  version = "1.20.5";
+  version = "1.20.6";
 
   src = fetchFromGitHub {
     owner = "denoland";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-j8aYps70yPH7excYdU99zWbtVsr/ok5cRX2Z6DAW0qU=";
+    sha256 = "sha256-L87zuHurh1t0NXGkpSTedTkwXGw/2ClEKJ9DWV9QVCY=";
   };
-  cargoSha256 = "sha256-NIUb9ifA06cPwMU3tY0lWJLcK8a8hjkdu/nlADPxWNg=";
+  cargoSha256 = "sha256-UOcxq/K6NAwuv0Fz0y7lm9MQuy0aJFJyxHlBR9lSKCU=";
 
   # Install completions post-install
   nativeBuildInputs = [ installShellFiles ];
