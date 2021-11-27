From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] emacsPackages.bqn-mode: update
Date: Sat, 27 Nov 2021 02:58:32 +0000
Message-ID: <147561.patch.b3ee94cabb81@nixpkgs.nixlore.dev>
In-Reply-To: <147561@nixpkgs.nixlore.dev>
References: <147561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147561/commits/b3ee94cabb8189144deaf9281817c046476c9377
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now in a new repository.
---
 .../editors/emacs/elisp-packages/bqn-mode/default.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/bqn-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/bqn-mode/default.nix
index f74402f5e6ef..8ae3bdfd9436 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/bqn-mode/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/bqn-mode/default.nix
@@ -5,13 +5,13 @@
 
 trivialBuild {
   pname = "bqn-mode";
-  version = "0.pre+unstable=2021-10-26";
+  version = "0.pre+date=2021-10-26";
 
   src = fetchFromGitHub {
-    owner = "AndersonTorres";
+    owner = "museoa";
     repo = "bqn-mode";
     rev = "89d6928d0653518c97bcb06ae156f8b1de1b8768";
-    sha256 = "0pnvfssglaqbjw6hw7vf7vffzjdbqscqhyl62vknml29yl7mjq05";
+    sha256 = "sha256-BWBZD/VJ0GrnFoZ6iJnGq8nv3D5uHw4Nlwsr+rR2214=";
   };
 
   meta = with lib; {
