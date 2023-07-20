From: "Infinidoge" <infinidoge@inx.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] firefox: correct capitalization in extension check error
Date: Thu, 20 Jul 2023 23:22:25 +0000
Message-ID: <244591.patch.db262d35698b@nixpkgs.nixlore.dev>
In-Reply-To: <244591@nixpkgs.nixlore.dev>
References: <244591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244591/commits/db262d35698b91db20582d92cd8cac8995978df9
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index 0b5fca6adcb9..91adf1d7e96d 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -110,7 +110,7 @@ let
         throw "Nix addons are only supported with signature enforcement disabled and addon sideloading enabled (eg. LibreWolf)"
       else builtins.map (a:
         if ! (builtins.hasAttr "extid" a) then
-        throw "nixExtensions has an invalid entry. Missing extid attribute. Please use fetchfirefoxaddon"
+        throw "nixExtensions has an invalid entry. Missing extid attribute. Please use fetchFirefoxAddon"
         else
         a
       ) (lib.optionals usesNixExtensions nixExtensions);
