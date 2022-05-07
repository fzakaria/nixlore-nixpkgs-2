From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/redmine: Drop darcs integration
Date: Sat, 07 May 2022 08:51:45 +0000
Message-ID: <171930.patch.3be58b2afc23@nixpkgs.nixlore.dev>
In-Reply-To: <171930@nixpkgs.nixlore.dev>
References: <171930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171930/commits/3be58b2afc2369c777f987359c0843e219e78590
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darcs support was dropped with Redmine 4.0.0. Thus, drop the darcs
integration.

For more information, see https://www.redmine.org/issues/26391.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/misc/redmine.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
index 696b8d1a25d9..45443b5f9f5b 100644
--- a/nixos/modules/services/misc/redmine.nix
+++ b/nixos/modules/services/misc/redmine.nix
@@ -234,7 +234,6 @@ in
         scm_git_command = "${pkgs.git}/bin/git";
         scm_cvs_command = "${pkgs.cvs}/bin/cvs";
         scm_bazaar_command = "${pkgs.breezy}/bin/bzr";
-        scm_darcs_command = "${pkgs.darcs}/bin/darcs";
       };
     };
 
@@ -299,7 +298,6 @@ in
         imagemagick
         breezy
         cvs
-        darcs
         git
         mercurial
         subversion
