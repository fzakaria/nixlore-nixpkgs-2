From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacs.pkgs.ada-mode: add myself as maintainer
Date: Wed, 18 Aug 2021 00:01:34 +0000
Message-ID: <134569.patch.976a346a398a@nixpkgs.nixlore.dev>
In-Reply-To: <134569@nixpkgs.nixlore.dev>
References: <134569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134569/commits/976a346a398a0c2b02396eeab8068936af71ae1f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/elpa-packages.nix            | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
index adf7d75ed5fc..332c43996b1b 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
@@ -96,6 +96,10 @@ self: let
         postInstall = ''
           ./install.sh --prefix=$out
         '';
+
+        meta = old.meta // {
+          maintainers = [ lib.maintainers.sternenseemann ];
+        };
       });
     };
 
