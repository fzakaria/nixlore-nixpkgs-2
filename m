From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/home-assistant: silly comment change
Date: Sun, 27 Jun 2021 17:32:34 +0000
Message-ID: <128447.patch.425bd5aa540d@nixpkgs.nixlore.dev>
In-Reply-To: <128447@nixpkgs.nixlore.dev>
References: <128447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128447/commits/425bd5aa540d52211562d01ca6dda2e06ef23907
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/home-assistant.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
index d68d7b05c173..cc4770dc4803 100644
--- a/nixos/modules/services/misc/home-assistant.nix
+++ b/nixos/modules/services/misc/home-assistant.nix
@@ -64,6 +64,7 @@ let
 
 in {
   meta.maintainers = teams.home-assistant.members;
+  # We are the maintainers, does ofBorg request our review for module changes?
 
   options.services.home-assistant = {
     # Running home-assistant on NixOS is considered an installation method that is unsupported by the upstream project.
