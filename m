From: "Alwin Berger" <alwin.berger@tu-dortmund.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] io: 2015.11.11 -> 2017.09.06
Date: Tue, 23 Feb 2021 20:36:15 +0000
Message-ID: <114168.patch.56201edbce7d@nixpkgs.nixlore.dev>
In-Reply-To: <114168@nixpkgs.nixlore.dev>
References: <114168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114168/commits/56201edbce7d0f6ca1f29512fa0ccd97037fe3a1
X-GitHub-Login: alwinber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/io/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/io/default.nix b/pkgs/development/interpreters/io/default.nix
index d1f4ac02fc85..8f8377460171 100644
--- a/pkgs/development/interpreters/io/default.nix
+++ b/pkgs/development/interpreters/io/default.nix
@@ -5,12 +5,12 @@
 }:
 
 stdenv.mkDerivation {
-  name = "io-2015.11.11";
+  name = "io-2017.09.06";
   src = fetchFromGitHub {
     owner = "stevedekorte";
     repo = "io";
-    rev = "1fc725e0a8635e2679cbb20521f4334c25273caa";
-    sha256 = "0ll2kd72zy8vf29sy0nnx3awk7nywpwpv21rvninjjaqkygrc0qw";
+    rev = "b8a18fc199758ed09cd2f199a9bc821f6821072a";
+    sha256 = "07rg1zrz6i6ghp11cm14w7bbaaa1s8sb0y5i7gr2sds0ijlpq223";
   };
 
   patches = [
