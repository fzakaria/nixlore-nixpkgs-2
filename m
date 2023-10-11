From: "Linus Karl" <linus.karl@eso.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] indilib: testcommit to see if it builds on darwin
Date: Wed, 11 Oct 2023 15:00:27 +0000
Message-ID: <260455.patch.793a368ed1c9@nixpkgs.nixlore.dev>
In-Reply-To: <260455@nixpkgs.nixlore.dev>
References: <260455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260455/commits/793a368ed1c98ade78807c5553583c5cc134ef03
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/science/astronomy/indilib/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/science/astronomy/indilib/default.nix b/pkgs/development/libraries/science/astronomy/indilib/default.nix
index d6d8919ccddf..6b0907379705 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/default.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/default.nix
@@ -58,6 +58,8 @@ stdenv.mkDerivation rec {
   # Socket address collisions between tests
   enableParallelChecking = false;
 
+  postFixup = "echo test";
+
   meta = with lib; {
     homepage = "https://www.indilib.org/";
     description = "Implementation of the INDI protocol for POSIX operating systems";
