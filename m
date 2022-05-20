From: "David" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlangR25: fix version
Date: Fri, 20 May 2022 14:14:53 +0000
Message-ID: <173773.patch.8581c7e4d1c2@nixpkgs.nixlore.dev>
In-Reply-To: <173773@nixpkgs.nixlore.dev>
References: <173773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173773/commits/8581c7e4d1c2e43dc9e4fa90e62c409d9db6293a
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/erlang/R25.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/R25.nix b/pkgs/development/interpreters/erlang/R25.nix
index 937ca964e904..f11633d3d1cc 100644
--- a/pkgs/development/interpreters/erlang/R25.nix
+++ b/pkgs/development/interpreters/erlang/R25.nix
@@ -3,6 +3,6 @@
 # How to obtain `sha256`:
 # nix-prefetch-url --unpack https://github.com/erlang/otp/archive/OTP-${version}.tar.gz
 mkDerivation {
-  version = "25.0-rc3";
-  sha256 = "1ir42hz81bzxn1shqq0gn824hxd6j774889vjy68psi95psfs8r2";
+  version = "25.0";
+  sha256 = "1nf72yiirdpxcs8m10xc04ryghxxc73x954x38m5a6fhv2hfhp2n";
 }
