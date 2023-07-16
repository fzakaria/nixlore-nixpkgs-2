From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.PLS: 0.897 -> 0.905
Date: Sun, 16 Jul 2023 07:57:46 +0000
Message-ID: <243776.patch.e79b9009e62e@nixpkgs.nixlore.dev>
In-Reply-To: <243776@nixpkgs.nixlore.dev>
References: <243776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243776/commits/e79b9009e62e5db5cbfa9c9db522a8548207c8a4
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/FractalBoy/perl-language-server/releases/tag/server-0.905%2Fclient-v0.0.17
ChangeLog: https://github.com/FractalBoy/perl-language-server/releases/tag/0.902
ChangeLog: https://github.com/FractalBoy/perl-language-server/releases/tag/0.901
ChangeLog: https://github.com/FractalBoy/perl-language-server/releases/tag/server-0.900%2Fclient-v0.0.15
ChangeLog: https://github.com/FractalBoy/perl-language-server/releases/tag/server-0.899%2Fclient-v0.0.14
ChangeLog: https://github.com/FractalBoy/perl-language-server/releases/tag/server-0.898%2Fclient-v0.0.13
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 3311de6b9de9..9df669ba3724 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20006,10 +20006,10 @@ with self; {
 
   PLS = buildPerlPackage {
     pname = "PLS";
-    version = "0.897";
+    version = "0.905";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MR/MREISNER/PLS-0.897.tar.gz";
-      hash = "sha256-3dzDrSbSgjQJ9l2NPKfCc4o4FwPiiSG1Vm8d2aJV6Ag=";
+      url = "mirror://cpan/authors/id/M/MR/MREISNER/PLS-0.905.tar.gz";
+      hash = "sha256-RVW1J5nBZBXDy/5eMB6gLKDrvDQhTH/lLx19ykUwLik=";
     };
     propagatedBuildInputs = [ Future IOAsync PPI PPR PathTiny PerlCritic PerlTidy PodMarkdown URI ];
     nativeBuildInputs = lib.optional stdenv.isDarwin shortenPerlShebang;
