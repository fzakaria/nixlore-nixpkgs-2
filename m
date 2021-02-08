From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] [nix-update-cpan] perlPackages.Specio: 0.46 -> 0.47
Date: Mon, 08 Feb 2021 11:37:46 +0000
Message-ID: <112386.patch.88d321332516@nixpkgs.nixlore.dev>
In-Reply-To: <112386@nixpkgs.nixlore.dev>
References: <112386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112386/commits/88d3213325168775863d318c9592a8a0507334e1
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index f3cf277486fc..04e06e51107a 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -18434,10 +18434,10 @@ let
 
   Specio = buildPerlPackage {
      pname = "Specio";
-     version = "0.46";
+     version = "0.47";
      src = fetchurl {
-       url = "mirror://cpan/authors/id/D/DR/DROLSKY/Specio-0.46.tar.gz";
-       sha256 = "15lmxffbzj1gq7n9m80a3ka8nqxmmk3p4azp33y6wv872shjmx0b";
+       url = "mirror://cpan/authors/id/D/DR/DROLSKY/Specio-0.47.tar.gz";
+       sha256 = "073a525as9vqaxyc90p3wycl6234m6vfw9rgaxz7gy248kqhf4zl";
      };
      propagatedBuildInputs = [ DevelStackTrace EvalClosure MROCompat ModuleRuntime RoleTiny SubQuote TryTiny ];
      buildInputs = [ TestFatal TestNeeds ];
