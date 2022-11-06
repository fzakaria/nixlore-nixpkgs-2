From: "Hraban Luyat" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] feat: update all packages
Date: Sun, 06 Nov 2022 13:11:48 +0000
Message-ID: <199851.patch.796754fc599c@nixpkgs.nixlore.dev>
In-Reply-To: <199851@nixpkgs.nixlore.dev>
References: <199851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199851/commits/796754fc599c4c31a5bd9e3162972e4b494a4b28
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/lisp-modules-lite/default.nix | 100 +++++++++---------
 1 file changed, 50 insertions(+), 50 deletions(-)

diff --git a/pkgs/development/lisp-modules-lite/default.nix b/pkgs/development/lisp-modules-lite/default.nix
index 16fe3638fb45..5795d96fb539 100644
--- a/pkgs/development/lisp-modules-lite/default.nix
+++ b/pkgs/development/lisp-modules-lite/default.nix
@@ -97,8 +97,8 @@ in
       owner = "40ants";
       repo = "doc";
       name = "doc-src";
-      rev = "fbaaeba78e01639ee6e8b3a867efe749c2f59d0d";
-      sha256 = "G4yh6mBY/45X9C0KEw5sErEHpMRZ+2lZzcTSH9kQDuk=";
+      rev = "6596ab8aa4eaf3b39be1d4d8e762eccb160e808e";
+      sha256 = "O/sMNLg7Q8WJyse/KGXw9whaelw94SYe2cZoD18/0ac=";
     };
     lispDependencies = [
       cl-ppcre
@@ -362,8 +362,8 @@ in
       name = "coalton-src";
       repo = "coalton";
       owner = "coalton-lang";
-      rev = "ae5a11a76a2ca2060499cf3fba22361cbe8d39a8";
-      sha256 = "FkEJdR+q+gRss2CrTBN90JnzvPWcHGc2KhLOaMOgW24=";
+      rev = "a0d39d22f64f4662f0b358dbe255e67aac1dc775";
+      sha256 = "ZkKl2WjozSkL+IUm9M8Da/QDKIZaVT/5w4lB+ICcoN4=";
     };
     systems = {
       coalton = {
@@ -578,8 +578,8 @@ in
       owner = "gwkkwg";
       repo = "cl-containers";
       name = "cl-containers-src";
-      rev = "3d1df53c22403121bffb5d553cf7acb1503850e7";
-      sha256 = "/pzhdbRpOLZafcFnUgD9yR8d6hXjx0Vm2hbZELCTRqM=";
+      rev = "cc491c299ebeb607a875e119a826b3acd4e2b3bf";
+      sha256 = "irffYp8F4rCKM4Ln8bNf8HIy0N1fBlP9qghO3HYA5j8=";
     };
     lispDependencies = [ metatilities-base ];
     lispCheckDependencies = [ lift ];
@@ -806,8 +806,8 @@ in
       name = "cl+ssl-src";
       repo = "cl-plus-ssl";
       owner = "cl-plus-ssl";
-      rev = "469c9f3c9d279473927a5eeb5a218776876bdf92";
-      sha256 = "7NayjFIJYvei+tyUrgmAzKBcKlvvdXAQMdIs5tw8WqE=";
+      rev = "1e2ffc9511df4b1c25c23e0313a642a610dae352";
+      sha256 = "3p2BEsD7pjvkYZcYwtOohwfhHc87gmheFPq/ZwKBjUc=";
     };
     lispDependencies = [
       alexandria
@@ -961,8 +961,8 @@ in
       src = pkgs.fetchFromGitHub {
         name = "clack-src";
         owner = "fukamachi";
-        rev = "960ab7bbe6488423892c46ee958f2fcca80fac7e";
-        sha256 = "sha256-3lblQ3q8tSqKujgi9PABRXwMccke/VlCxfRA9lwP5u0=";
+        rev = "39b4d1381e48c4e06236259e51f6fc742950d20d";
+        sha256 = "EFSKGDAhRoQn09jKvEU/Ei/9bthcBDeSG1njHB/kY8w=";
         repo = "clack";
       };
 
@@ -1027,8 +1027,8 @@ in
     name = "closer-mop-src";
     repo = "closer-mop";
     owner = "pcostanza";
-    rev = "60d05d6057bd2c8f37790989ffe2a2676c179f23";
-    sha256 = "sha256-pOFP68j1P/vxilTNV7P2EqzDtk8qG4OrLuLszcIGdpU=";
+    rev = "1d287c4ee9fafa049c0cf99d9c55e294fd3f934b";
+    sha256 = "AqjirlFAiBncoltF9yNzwMbrc+FRl59eP1pu6FPqrfo=";
   })) {};
 
   clss = callPackage (self: with self; lispify [ array-utils plump ] (pkgs.fetchFromGitHub {
@@ -1071,8 +1071,8 @@ in
     name = "colorize-src";
     repo = "colorize";
     owner = "kingcons";
-    rev = "ea676b584e0899cec82f21a9e6871172fe3c0eb5";
-    sha256 = "sha256-ibMfRqzw8Q28UrAdm4/AIS866rk5Qud2HLl+puIkr90=";
+    rev = "f5ed4b342c40257178ebe176108792c01d2e1187";
+    sha256 = "zrtxCmLEAz0xclLaxXo4T7O8vbHYGEbsmCoSDV8Ib70=";
   })) {};
 
   common-doc = callPackage (self: with self; lispDerivation {
@@ -1080,8 +1080,8 @@ in
       owner = "CommonDoc";
       repo = "common-doc";
       name = "common-doc-src";
-      rev = "1406ab65b8f111f14f1b7759a1a83c65ced763ab";
-      sha256 = "9UrUzUoxjqUo4qXNRhYyY5Mf7pcSFH+rjoUEceGKUw8=";
+      rev = "bcde4cfee3d34482d9830c8f9ea45454c73cf5aa";
+      sha256 = "Sjnwj/rX8OK5JXFWApryqGBr9Iy/7xLaXLVgdgYn7C8=";
     };
     # These all use practically the same dependencies. Light-weight enough that
     # it’s not worth the hassle to split them up, IMO.
@@ -1144,8 +1144,8 @@ in
       owner = "fukamachi";
       repo = "cl-dbi";
       name = "cl-dbi-src";
-      rev = "738a74dd69adb2a7c21fa67e140d89c7df25b227";
-      sha256 = "z4VEjEK7onbfigg4s1E6+972PMkBnZlcq+hpjaw6Hzk=";
+      rev = "325c76dad69a48e9fe2ac68b50f195b00a00c805";
+      sha256 = "vPoECC7hey8ESuR1gk6cSPxFnsv591NxbHnmk6hnGcM=";
     };
 
     systems = {
@@ -1166,8 +1166,8 @@ in
       name = "dexador-src";
       repo = "dexador";
       owner = "fukamachi";
-      rev = "9645a9cbdc337accbd42ca60bfd1bc371612bf25";
-      sha256 = "iFfNcLJQYSGN+eWCe44keFqR1OufBIJTWNa8MqklwkI=";
+      rev = "6469dff495a92be6927d7a2424d0f1a40de54c2b";
+      sha256 = "3GarLSeXfIBN+dFAnItPihQQvhrpdOJG/v75pTJFS5w=";
     };
     lispDependencies = [
       alexandria
@@ -1446,8 +1446,8 @@ in
       owner = "eudoxia0";
       repo = "find-port";
       name = "find-port-src";
-      rev = "811727f88d7f000623bf92fdb0e64678a7112a28";
-      sha256 = "MavFV5bYVtB4BrBgwHxJX5NeEaYekTKxO6v3JdrBhrs=";
+      rev = "666040f72abda155a87576652f0e0fae98b27c13";
+      sha256 = "J5Za5qJ8FXSP/LnjVHs6J13tZ/88r/rKAaea+RWeq8I=";
     };
   }) {};
 
@@ -1465,8 +1465,8 @@ in
       name = "float-features-src";
       repo = "float-features";
       owner = "Shinmera";
-      rev = "d324a09bf4a78983efbdd18bd08bd54fd84c899b";
-      sha256 = "KCJbLV8Whu7fzlzpfPyz3x42xC9EMJWvdSagl9ZlGuA=";
+      rev = "46371c28982c227b04ceb8662956aef4a35e6c88";
+      sha256 = "xHF0caDyLmUFC0kUJGz8XPPWpEsf+CY6Lfh+YLSCkmA=";
     };
     lispDependencies = [ documentation-utils ];
     lispCheckDependencies = [ parachute ];
@@ -2008,8 +2008,8 @@ in
     name = "lift-src";
     owner = "gwkkwg";
     repo = "lift";
-    rev = "074601e7e18ebeb4fb9547eff70b52337ab18310";
-    sha256 = "sha256-3WCwYgXQJ4mHyZrTtiKq2Bwiue1HJ/O3zYjj6QyxI5Q=";
+    rev = "979e1e7270bc2facc783a28f85dffe8dadb6ebfc";
+    sha256 = "6+nxCJTTV6evgk397domqP1SzcRNNLbi/ak/PRxzB6I=";
   })) {};
 
   lisp-namespace = callPackage (self: with self; lispDerivation {
@@ -2082,8 +2082,8 @@ in
       owner = "40ants";
       repo = "log4cl-extras";
       name = "log4cl-extras-src";
-      rev = "c0d34c3c953ee4b5d052f03d6cc63ade90a76437";
-      sha256 = "Oj2p+xc3PqmNNzKr6tK6Ug8o4VlMQl2QcFGsvNV3W7c=";
+      rev = "960d4a8fc214e1fe1cbac09f9d90dc80f07048a9";
+      sha256 = "z8+Q0YHS0nZHFA8EkC+uZNq2JRs4YClwuXLWRiKa1QI=";
     };
   }) {};
 
@@ -2124,8 +2124,8 @@ in
       name = "metabang-bind-src";
       owner = "gwkkwg";
       repo = "metabang-bind";
-      rev = "9ab6e64a30261df109549d21ee7940df87db66bb";
-      sha256 = "sha256-ed01iQytK5lp41aBBGa5bKB5S90BKgF6G5wgIMWlARk=";
+      rev = "02b799ba5f5fe58655056c3046104528f22a437a";
+      sha256 = "2YNkAblawTEBG/+Qt1n13oaCRKOXJgdKDOyFG5EYQ4o=";
     };
     lispCheckDependencies = [ lift ];
   }) {};
@@ -2146,8 +2146,8 @@ in
     lispSystem = "mgl-pax";
     src = pkgs.fetchFromGitHub {
       name = "mgl-pax-src";
-      rev = "291b513193540ab8e328c919e5e9126a483e52cc";
-      sha256 = "sha256-rLg396GcqtGDJmP6D++7BqTqGMV48YjhUZ35Wiiw6+4=";
+      rev = "37775bff24810f39892e28777028dc01c620d4f2";
+      sha256 = "dVK+wiSQz4hnDeAwRu1KDxoYinD+MyAmqvnj65le8Nc=";
       owner = "melisgl";
       repo = "mgl-pax";
     };
@@ -2223,8 +2223,8 @@ in
       owner = "osicat";
       repo = "osicat";
       name = "osicat-src";
-      rev = "a8bfead630a3c8a8792dcb77a5983a4c5ac6a56c";
-      sha256 = "b38LAAsRnnpVQ26E00PBskmGL9oG0NHnqOhM80Lwsr8=";
+      rev = "2421f0d9608aac44ac0e18b2b5e1ff23c953f190";
+      sha256 = "HLxSeuRShhf5+zhpm9pofKg8jwg4/Qfq1QfO0BP8+Dw=";
     };
     # I am ashamed to say I /still/ don’t know how dynamic linking really works
     # in Nix. My God it’s not a learning curve it’s a fractal.
@@ -2354,8 +2354,8 @@ in
       owner = "40ants";
       repo = "reblocks";
       name = "reblocks-src";
-      rev = "88c99b8bc5d9e2888b3dfedbd132a00a01b1fe9e";
-      sha256 = "vLacastbgCCLPsXKU6rhZxpx+ZI/6Fqbt7j700GCkLQ=";
+      rev = "1a61b74ed6d93dbfac2baa26b21b717d04b46f4b";
+      sha256 = "17K1ikesE8XjbSrJcTA/6GCMDBoiXw42gq4FXqZmC1w=";
     };
     lispCheckDependencies = [ hamcrest ];
     lispDependencies = [
@@ -2463,8 +2463,8 @@ in
       owner = "ruricolist";
       repo = "serapeum";
       name = "serapeum-src";
-      rev = "9b041a9938b15e3ce017784842c85df2c5f8e9f1";
-      sha256 = "p0NMPzw/6jT1r0A+OuSjFvmsXcy5FA2uZ4YY+jsoKAo=";
+      rev = "db4185593f66641c6f5f9851a84417a5f81c30b2";
+      sha256 = "v2V7A/+K02hs/fnAl95uhfQi8/Y7f2TLMaLVIruJoHc=";
     };
     lispSystem = "serapeum";
     lispDependencies = [
@@ -2546,8 +2546,8 @@ export LD_LIBRARY_PATH=''${LD_LIBRARY_PATH+$LD_LIBRARY_PATH:}${osicat}/lib
       owner = "ruricolist";
       repo = "spinneret";
       name = "spinneret-src";
-      rev = "c638fb73de220d71b8ab00627405525424527587";
-      sha256 = "4+dIzE/ZXB9i0rKgvKaL+OjZ9p0ym/J9VYp90IbUbXs=";
+      rev = "e96809eab20fe47a3ab466ddf575cd0de7791176";
+      sha256 = "2U1vMIDagTT6W+2m7Jji4qMkWakkwMVnJW8ZIh0tJ8o=";
     };
     lispCheckDependencies = [ fiveam parenscript ];
 
@@ -2850,8 +2850,8 @@ export LD_LIBRARY_PATH=''${LD_LIBRARY_PATH+$LD_LIBRARY_PATH:}${osicat}/lib
     name = "trivial-mimes-src";
     repo = "trivial-mimes";
     owner = "Shinmera";
-    rev = "076655a2dc8d2563991c59c707c884d27fd27f1e";
-    sha256 = "sha256-8KifeVu/uPm0iBmAY62PkqNNDpAQcA3qVTyA4/Q3Zzc=";
+    rev = "fd07c43e6bc39fefee7608a41cc4c9286ef81e59";
+    sha256 = "8xzwY4GBtPfSRyXN/XLYm3qqCaQXX2IoMVodFOtwoms=";
   })) {};
 
   trivial-open-browser = callPackage (self: with self; lispify [ ] (pkgs.fetchFromGitHub {
@@ -2876,8 +2876,8 @@ export LD_LIBRARY_PATH=''${LD_LIBRARY_PATH+$LD_LIBRARY_PATH:}${osicat}/lib
       owner = "gwkkwg";
       repo = "trivial-shell";
       name = "trivial-shell-src";
-      rev = "e02ec191b34b52deca5d1c4ee99d4fa13b8772e0";
-      sha256 = "BWEx0TrGKEeECA/loODJ2++79Z4CX2S9dlIXGQudtyI=";
+      rev = "ad4218b62bea99ef10c1675eeba5cd96c763e46e";
+      sha256 = "oZQSD55XdLazzouSbvOBFjC6kTFWILw+vui62BRpRlo=";
     };
     lispCheckDependencies = [ lift ];
   }) {};
@@ -2897,8 +2897,8 @@ export LD_LIBRARY_PATH=''${LD_LIBRARY_PATH+$LD_LIBRARY_PATH:}${osicat}/lib
       owner = "gwkkwg";
       repo = "trivial-timeout";
       name = "trivial-timeout-src";
-      rev = "27b21a6651b24554191c28953e2a8cce69a2a16c";
-      sha256 = "B7zd4A/Au2lDzCnjn2bwsW5tWNOrNlB2IiqGuS5Z+ls=";
+      rev = "126340fc64fb08f24940f9228fe941cd59e27d37";
+      sha256 = "HQfpir7UlGQ0bG6xvVkmbaBmzmI2HKkIznaKaeuC9b8=";
     };
   }) {};
 
@@ -2966,8 +2966,8 @@ export LD_LIBRARY_PATH=''${LD_LIBRARY_PATH+$LD_LIBRARY_PATH:}${osicat}/lib
     src = pkgs.fetchFromGitHub {
       owner = "marcoheisig";
       repo = "Typo";
-      rev = "0e883490f81edf2a1be4e5b101d1caec78d7853b";
-      sha256 = "1W+wCd8B6nHctfC6VsGY6kMb53Cmebk6dPkcN6iclSE=";
+      rev = "303e21c38b1773f7d6f87eeb7f03617c286c4a44";
+      sha256 = "P3C4az3Pl6Xea+RW8C7e4qc/kw3yUCouexpGbv8nFCg=";
     };
     lispAsdPath = [ "code" ];
     preCheck = ''
@@ -3046,8 +3046,8 @@ export LD_LIBRARY_PATH=''${LD_LIBRARY_PATH+$LD_LIBRARY_PATH:}${osicat}/lib
       owner = "jech";
       repo = "cl-yacc";
       name = "cl-yacc-src";
-      rev = "1334f5469251ffb3f8738a682dc8ee646cb26635";
-      sha256 = "K9LJC4Q79xomFv8rAEHiX34CV0Zye+W8bWpv5P41JJk=";
+      rev = "1812e05317dcab1e97905625c018c043d71f9187";
+      sha256 = "58XGb6nm51ljEhgQYcmz8/r1OudxmIetnpnWE7UnJ7k=";
     };
   }) {};
 
