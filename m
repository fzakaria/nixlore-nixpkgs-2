From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fixup perl-completion
Date: Wed, 14 Dec 2022 00:13:09 +0000
Message-ID: <205985.patch.acdafe0b3a64@nixpkgs.nixlore.dev>
In-Reply-To: <205985@nixpkgs.nixlore.dev>
References: <205985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205985/commits/acdafe0b3a641368b4cde931db9e6d04495c1de1
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/perl-completion/default.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/perl-completion/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/perl-completion/default.nix
index ad12c606abb9..368b4443d1b4 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/perl-completion/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/perl-completion/default.nix
@@ -1,9 +1,9 @@
 { lib
-, trivial-build
+, trivialBuild
 , fetchurl
 }:
 
-trivial-build {
+trivialBuild {
   name = "perl-completion";
 
   src = fetchurl {
