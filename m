From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/64] treewide: fix misspellings of "accessible"
Date: Thu, 12 May 2022 06:17:55 +0000
Message-ID: <172663.patch.f1cdd6f9fc5f@nixpkgs.nixlore.dev>
In-Reply-To: <172663@nixpkgs.nixlore.dev>
References: <172663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172663/commits/f1cdd6f9fc5f234bf009ad18d002cf2bb9be8ec3
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/hy.section.md         | 2 +-
 nixos/modules/services/web-apps/nextcloud.nix  | 2 +-
 pkgs/applications/emulators/ryujinx/updater.sh | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/doc/languages-frameworks/hy.section.md b/doc/languages-frameworks/hy.section.md
index a851ff24dfc2..fe6e6e65545c 100644
--- a/doc/languages-frameworks/hy.section.md
+++ b/doc/languages-frameworks/hy.section.md
@@ -7,7 +7,7 @@
 You can install `hy` via nix-env or by adding it to `configuration.nix` by reffering to it as a `hy` attribute. This kind of installation adds `hy` to your environment and it succesfully works with `python3`.
 
 ::: {.caution}
-Packages that are installed with your python derivation, are not accesible by `hy` this way.
+Packages that are installed with your python derivation, are not accessible by `hy` this way.
 :::
 
 ### Installation with packages {#installation-with-packages}
diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index a4b886821ebf..efa965a4663e 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -329,7 +329,7 @@ in {
         default = [];
         description = ''
           Trusted domains, from which the nextcloud installation will be
-          acessible.  You don't need to add
+          accessible.  You don't need to add
           <literal>services.nextcloud.hostname</literal> here.
         '';
       };
diff --git a/pkgs/applications/emulators/ryujinx/updater.sh b/pkgs/applications/emulators/ryujinx/updater.sh
index 3f6acf5e44d4..25b73e3f7d84 100755
--- a/pkgs/applications/emulators/ryujinx/updater.sh
+++ b/pkgs/applications/emulators/ryujinx/updater.sh
@@ -16,7 +16,7 @@ if [ -z "${GITHUB_TOKEN:-}" ]; then
 fi
 
 # or provide the new version manually
-# manually modify and uncomment or export these env vars in your shell so they're accessable within the script
+# manually modify and uncomment or export these env vars in your shell so they're accessible within the script
 # make sure you don't commit your changes here
 #
 # NEW_VERSION=""
