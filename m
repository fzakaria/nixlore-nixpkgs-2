From: "Prata" <15230675+pvgmenegasso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update installing-from-other-distro.section.md
Date: Thu, 22 Sep 2022 22:15:35 +0000
Message-ID: <192491.patch.fdeb9103a033@nixpkgs.nixlore.dev>
In-Reply-To: <192491@nixpkgs.nixlore.dev>
References: <192491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192491/commits/fdeb9103a0335ae8f12e03571e1343278d016d87
X-GitHub-Login: pvgmenegasso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../installation/installing-from-other-distro.section.md      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/installation/installing-from-other-distro.section.md b/nixos/doc/manual/installation/installing-from-other-distro.section.md
index e513329086ed..f3b943434565 100644
--- a/nixos/doc/manual/installation/installing-from-other-distro.section.md
+++ b/nixos/doc/manual/installation/installing-from-other-distro.section.md
@@ -21,8 +21,8 @@ The first steps to all these are the same:
     Short version:
 
     ```ShellSession
-    sh <(curl -L https://nixos.org/nix/install) --no-daemon && |  
-    . $HOME/.nix-profile/etc/profile.d/nix.sh # …or open a fresh shell
+    sh <(curl -L https://nixos.org/nix/install) --no-daemon && \
+    . $HOME/.nix-profile/etc/profile.d/nix.sh
     ```
 
     More details in the [ Nix
