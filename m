From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] emacsPackages.perl-completion: deprecate phases
Date: Mon, 16 Aug 2021 19:45:43 +0000
Message-ID: <134350.patch.cb899db2ee79@nixpkgs.nixlore.dev>
In-Reply-To: <134350@nixpkgs.nixlore.dev>
References: <134350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134350/commits/cb899db2ee79390d5816a39f13ae97117dfd6ab4
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/perl-completion/default.nix    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/perl-completion/default.nix b/pkgs/applications/editors/emacs/elisp-packages/perl-completion/default.nix
index e14e5ed8cc23..515254a42a98 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/perl-completion/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/perl-completion/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation {
     sha256 = "0x6qsgs4hm87k0z9q3g4p6508kc3y123j5jayll3jf3lcl2vm6ks";
   };
 
-  phases = [ "installPhase"];
+  dontUnpack = true;
 
   installPhase = ''
     install -d $out/share/emacs/site-lisp
