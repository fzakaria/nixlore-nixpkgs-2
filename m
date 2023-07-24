From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/42] nixos/README.md: GitHub markdown fixes
Date: Mon, 24 Jul 2023 21:20:27 +0000
Message-ID: <245243.patch.15ca783f10e9@nixpkgs.nixlore.dev>
In-Reply-To: <245243@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243/commits/15ca783f10e9558f922394f26fb36e508fce8111
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/README.md | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/README.md b/nixos/README.md
index 6e966e7a65d0..7f66a132fb94 100644
--- a/nixos/README.md
+++ b/nixos/README.md
@@ -8,9 +8,9 @@ https://nixos.org/nixos and in the manual in doc/manual.
 
 You can add new module to your NixOS configuration file (usually it’s `/etc/nixos/configuration.nix`). And do `sudo nixos-rebuild test -I nixpkgs=<path to your local nixpkgs folder> --fast`.
 
-## (Reviewing contributions)
+## Reviewing contributions
 
-### Module updates {#reviewing-contributions-module-updates}
+### Module updates
 
 Module updates are submissions changing modules in some ways. These often contains changes to the options or introduce new options.
 
@@ -47,7 +47,7 @@ Sample template for a module update review is provided below.
 ##### Comments
 ```
 
-### New modules {#reviewing-contributions-new-modules}
+### New modules
 
 New modules submissions introduce a new module to NixOS.
 
