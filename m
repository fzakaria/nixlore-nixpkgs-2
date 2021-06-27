From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/home-assistant: MYYY PRECIOUS!
Date: Sun, 27 Jun 2021 17:32:36 +0000
Message-ID: <128447.patch.63ac5ae8e83b@nixpkgs.nixlore.dev>
In-Reply-To: <128447@nixpkgs.nixlore.dev>
References: <128447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128447/commits/63ac5ae8e83b190973689fb2a0bb98a86671f0ea
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/home-assistant.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
index cc4770dc4803..bdc8b68b4806 100644
--- a/nixos/modules/services/misc/home-assistant.nix
+++ b/nixos/modules/services/misc/home-assistant.nix
@@ -63,7 +63,7 @@ let
   };
 
 in {
-  meta.maintainers = teams.home-assistant.members;
+  meta.maintainers = maintainers.hexa;
   # We are the maintainers, does ofBorg request our review for module changes?
 
   options.services.home-assistant = {
