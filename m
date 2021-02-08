From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] [nix-update-cpan] perlPackages.ClassObservable: 1.04 -> 2.000
Date: Mon, 08 Feb 2021 11:36:28 +0000
Message-ID: <112386.patch.dc34bff6455f@nixpkgs.nixlore.dev>
In-Reply-To: <112386@nixpkgs.nixlore.dev>
References: <112386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112386/commits/dc34bff6455fc69a35a39b88f631f4a56ca7fd92
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 4e6543b69dea..5fc0020aa625 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -3020,10 +3020,10 @@ let
 
   ClassObservable = buildPerlPackage {
     pname = "Class-Observable";
-    version = "1.04";
+    version = "2.000";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CW/CWINTERS/Class-Observable-1.04.tar.gz";
-      sha256 = "3ef18733a0f03c113f3bcf8ac50476e09ca1fe6234f4aaacaa24dfca95168094";
+      url = "mirror://cpan/authors/id/A/AR/ARISTOTLE/Class-Observable-2.000.tar.gz";
+      sha256 = "0zpiswdhlyvw0pq46q7lv8na9ag4j7v9h1gd0z7myyf383ih2cwh";
     };
     propagatedBuildInputs = [ ClassISA ];
   };
