From: "Sebastien Braun" <sebastien@sebbraun.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlangR23: 23.1.2 -> 23.1.4
Date: Mon, 07 Dec 2020 12:36:50 +0000
Message-ID: <106167.patch.348bb38fb80e@nixpkgs.nixlore.dev>
In-Reply-To: <106167@nixpkgs.nixlore.dev>
References: <106167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106167/commits/348bb38fb80e4680132737580ddfa12c154904f3
X-GitHub-Login: braunse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/erlang/R23.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/R23.nix b/pkgs/development/interpreters/erlang/R23.nix
index 3ad55d806a57..53d1b49c3756 100644
--- a/pkgs/development/interpreters/erlang/R23.nix
+++ b/pkgs/development/interpreters/erlang/R23.nix
@@ -3,8 +3,8 @@
 # How to obtain `sha256`:
 # nix-prefetch-url --unpack https://github.com/erlang/otp/archive/OTP-${version}.tar.gz
 mkDerivation {
-  version = "23.1.2";
-  sha256 = "06dp2sw486khy2lc34cw5dca58ii5jvi26dpchiqxnmyvd6995z0";
+  version = "23.1.4";
+  sha256 = "16ssxmrgjgvzg06aa1l4wz9rrdjfy39k22amgabxwb5if1g8bg8z";
 
   prePatch = ''
     substituteInPlace make/configure.in --replace '`sw_vers -productVersion`' "''${MACOSX_DEPLOYMENT_TARGET:-10.12}"
