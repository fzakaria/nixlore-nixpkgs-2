From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vault: 1.6.0 -> 1.6.1
Date: Wed, 06 Jan 2021 00:32:25 +0000
Message-ID: <108535.patch.75b41e5b4245@nixpkgs.nixlore.dev>
In-Reply-To: <108535@nixpkgs.nixlore.dev>
References: <108535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108535/commits/75b41e5b4245b747fd732ceb9a5f36dd2da04738
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/vault/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/vault/default.nix b/pkgs/tools/security/vault/default.nix
index 4b460e74024b..d90df6b46a19 100644
--- a/pkgs/tools/security/vault/default.nix
+++ b/pkgs/tools/security/vault/default.nix
@@ -2,13 +2,13 @@
 
 buildGoPackage rec {
   pname = "vault";
-  version = "1.6.0";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "vault";
     rev = "v${version}";
-    sha256 = "13fasdiijxy87m33wfyd8gylyz556i0bdd7xp706ip2fcckrmz7a";
+    sha256 = "sha256-h3Qk4wrfHa3dpcdg1/pJ9LaixdS9MDSJ5yPb9wX1/t0=";
   };
 
   goPackagePath = "github.com/hashicorp/vault";
