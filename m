From: "Shane Sveller" <shane@sveller.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] erlang: 25.0 -> 25.0.2
Date: Wed, 20 Jul 2022 10:13:09 +0000
Message-ID: <182191.patch.01be5227ea12@nixpkgs.nixlore.dev>
In-Reply-To: <182191@nixpkgs.nixlore.dev>
References: <182191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182191/commits/01be5227ea12d56c916cf3ee7ab047cfe79d7034
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.erlang.org/patches/otp-25.0.1
https://www.erlang.org/patches/otp-25.0.2
(cherry picked from commit ddcc8217dcd4989f6af9b66375d9f3c739f4c974)
---
 pkgs/development/interpreters/erlang/R25.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/R25.nix b/pkgs/development/interpreters/erlang/R25.nix
index f11633d3d1cc..4d56472baf55 100644
--- a/pkgs/development/interpreters/erlang/R25.nix
+++ b/pkgs/development/interpreters/erlang/R25.nix
@@ -3,6 +3,6 @@
 # How to obtain `sha256`:
 # nix-prefetch-url --unpack https://github.com/erlang/otp/archive/OTP-${version}.tar.gz
 mkDerivation {
-  version = "25.0";
-  sha256 = "1nf72yiirdpxcs8m10xc04ryghxxc73x954x38m5a6fhv2hfhp2n";
+  version = "25.0.2";
+  sha256 = "01jgmrskm04vdx560wry4xjy7xj57b82fhwyhn42hpv5k3dz4lp7";
 }
