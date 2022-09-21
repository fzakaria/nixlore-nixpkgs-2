From: "cw789" <789@webuhu.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] erlang: 25.0.3 -> 25.1
Date: Wed, 21 Sep 2022 11:17:55 +0000
Message-ID: <192234.patch.90c8fcab1dc8@nixpkgs.nixlore.dev>
In-Reply-To: <192234@nixpkgs.nixlore.dev>
References: <192234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192234/commits/90c8fcab1dc89e7f3d2f2b7a3ddf4f54f4f90668
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/erlang/R25.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/R25.nix b/pkgs/development/interpreters/erlang/R25.nix
index 381ea8d5c227..5fed08962095 100644
--- a/pkgs/development/interpreters/erlang/R25.nix
+++ b/pkgs/development/interpreters/erlang/R25.nix
@@ -3,6 +3,6 @@
 # How to obtain `sha256`:
 # nix-prefetch-url --unpack https://github.com/erlang/otp/archive/OTP-${version}.tar.gz
 mkDerivation {
-  version = "25.0.3";
-  sha256 = "0zchcm7gv52j30fq5p658h9c593ziirq09kkah6mpsvjfdsmvmgl";
+  version = "25.1";
+  sha256 = "1wrdcc576ad4fibm95c3mfni8sg1h536b4affdj05qg5cyjjwwis";
 }
