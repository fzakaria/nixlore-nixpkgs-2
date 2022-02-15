From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.emv: relax pycountry constraint
Date: Tue, 15 Feb 2022 13:36:49 +0000
Message-ID: <160171.patch.b103bca97752@nixpkgs.nixlore.dev>
In-Reply-To: <160171@nixpkgs.nixlore.dev>
References: <160171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160171/commits/b103bca9775237c6d04feffda99d8f90b63113be
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/emv/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/emv/default.nix b/pkgs/development/python-modules/emv/default.nix
index 62dcc44ca593..a4834a84656b 100644
--- a/pkgs/development/python-modules/emv/default.nix
+++ b/pkgs/development/python-modules/emv/default.nix
@@ -40,6 +40,7 @@ buildPythonPackage rec {
       --replace '"argparse==1.4.0",' "" \
       --replace "click==7.1.2" "click" \
       --replace "pyscard==2.0.0" "pyscard" \
+      --replace "pycountry==20.7.3" "pycountry" \
       --replace "terminaltables==3.1.0" "terminaltables"
   '';
 
