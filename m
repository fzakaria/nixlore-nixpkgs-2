From: "Marc 'risson' Schmitt" <marc.schmitt@risson.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/23] Fix documentation generation
Date: Sun, 29 Nov 2020 05:06:02 +0000
Message-ID: <105319.patch.a1cd96e89267@nixpkgs.nixlore.dev>
In-Reply-To: <105319@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319/commits/a1cd96e89267c564bfd8fe7d3f3f4c9e35a17fbb
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marc 'risson' Schmitt <marc.schmitt@risson.space>
---
 nixos/modules/security/pam/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/security/pam/default.nix b/nixos/modules/security/pam/default.nix
index d32e7cffcdd2..5b772893bdde 100644
--- a/nixos/modules/security/pam/default.nix
+++ b/nixos/modules/security/pam/default.nix
@@ -73,7 +73,7 @@ let
     type = entriesType entryType;
     default = {};
     description = ''
-      The ${moduleType}-type entries of this service.
+      The ${entryType}-type entries of this service.
     '';
 
   };
@@ -86,7 +86,7 @@ let
         example = utils.pam.entryTypes;
         description = ''
           By default, all enabled PAM modules add their configuration under
-          security.pam.services.<name>.{account,auth,password,session}. This
+          security.pam.services.*.{account,auth,password,session}. This
           option allows to opt out of this by type of entries. The provided
           example will get you a service with none of the defaults.
         '';
