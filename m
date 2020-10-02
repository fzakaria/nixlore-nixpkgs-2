From: "Ying Kanyang (Harry Ying)" <lexuge3yky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smartdns: 30 -> 33
Date: Fri, 02 Oct 2020 01:02:55 +0000
Message-ID: <99347.patch.f0a5dd2a2088@nixpkgs.nixlore.dev>
In-Reply-To: <99347@nixpkgs.nixlore.dev>
References: <99347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99347/commits/f0a5dd2a208851553a0765db1e3299875e495c56
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump release from 30 to 33 for smartdns.
---
 pkgs/tools/networking/smartdns/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/smartdns/default.nix b/pkgs/tools/networking/smartdns/default.nix
index 62a9aaf216cc..ca40012433ef 100644
--- a/pkgs/tools/networking/smartdns/default.nix
+++ b/pkgs/tools/networking/smartdns/default.nix
@@ -2,14 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "smartdns";
-  version =
-    "30"; # This would be used later in the next release as the FHS commit integrated into realse 31.
+  version = "33";
 
   src = fetchFromGitHub {
     owner = "pymumu";
     repo = pname;
-    rev = "3ad7cd7f454eec2fbdf338c0eb0541da301f1e73";
-    sha256 = "1y9p8gxpj2k4a10maggkxg8l55jvr7x1wyxi69waxf56ggh2dvv0";
+    rev = "Release${version}";
+    sha256 = "0cmzpm4y1yi96mg2cz2byqw6vl62dgnikldy08q43vi7jl3y0749";
   };
 
   buildInputs = [ openssl ];
