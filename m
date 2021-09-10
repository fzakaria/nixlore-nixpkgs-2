From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] emacsPackages.sunrise-commander: 0.0.0-unstable=2021-04-23 -> 0.0.0+unstable=2021-07-22
Date: Fri, 10 Sep 2021 04:13:56 +0000
Message-ID: <137248.patch.309ed626af1d@nixpkgs.nixlore.dev>
In-Reply-To: <137248@nixpkgs.nixlore.dev>
References: <137248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137248/commits/309ed626af1d5ce67ef910a28db06652a34f1f98
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/sunrise-commander/default.nix      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/sunrise-commander/default.nix b/pkgs/applications/editors/emacs/elisp-packages/sunrise-commander/default.nix
index 8e29fd48c833..095d79bdf62b 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/sunrise-commander/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/sunrise-commander/default.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "sunrise-commander";
-  version = "0.0.0-unstable=2021-04-23";
+  version = "0.0.0+unstable=2021-07-22";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
-    rev = "db880fbea03d2db00db1398c91918c3c6f0392e3";
-    hash = "sha256-IGHCKYQaGUapaA9vxq0xO58KCpBPOiQpHqrEaHK0usE=";
+    rev = "7662f635c372224e2356d745185db1e718fb7ee4";
+    hash = "sha256-NYUqJ2rDidVchX2B0+ApNbQeZFxxCnKRYXb6Ia+NzLI=";
   };
 
   buildInputs = [
