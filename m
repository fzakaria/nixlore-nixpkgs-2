From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] aliases: deprecate nix versioned top-level aliases
Date: Thu, 14 Jul 2022 22:26:18 +0000
Message-ID: <181535.patch.fa32bc4e7c20@nixpkgs.nixlore.dev>
In-Reply-To: <181535@nixpkgs.nixlore.dev>
References: <181535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181535/commits/fa32bc4e7c20622f2bfb46b34922ed7eaf0d2fef
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index bf0a61c3c2e8..26032d05c97c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -944,9 +944,9 @@ mapAliases ({
   nixStable = nixVersions.stable; # Added 2022-01-24
   nixUnstable = nixVersions.unstable; # Added 2022-01-26
   nix_2_3 = nixVersions.nix_2_3;
-  nix_2_4 = nixVersions.nix_2_4;
-  nix_2_5 = nixVersions.nix_2_5;
-  nix_2_6 = nixVersions.nix_2_6;
+  nix_2_4 = throw "'nix' top-level versioned aliases were deprecated in favor of 'nixVersions' attrset"; # added 2022-07-15
+  nix_2_5 = throw "'nix' top-level versioned aliases were deprecated in favor of 'nixVersions' attrset"; # added 2022-07-15
+  nix_2_6 = throw "'nix' top-level versioned aliases were deprecated in favor of 'nixVersions' attrset"; # added 2022-07-15
   nixopsUnstable = nixops_unstable; # Added 2022-03-03
   nixosTest = testers.nixosTest; # Added 2022-05-05
   nixui = throw "nixui has been removed from nixpkgs, due to the project being unmaintained"; # Added 2022-05-23
