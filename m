From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] pkgs/hover: include version in store path
Date: Thu, 12 Aug 2021 06:40:25 +0000
Message-ID: <133591.patch.4dc75dcb672b@nixpkgs.nixlore.dev>
In-Reply-To: <133591@nixpkgs.nixlore.dev>
References: <133591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133591/commits/4dc75dcb672b35ce36ecf25221780226ea6e57de
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/hover/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/hover/default.nix b/pkgs/development/tools/hover/default.nix
index d3e72811db8b..71264a03da9c 100644
--- a/pkgs/development/tools/hover/default.nix
+++ b/pkgs/development/tools/hover/default.nix
@@ -85,7 +85,7 @@ let
 
 in
 buildFHSUserEnv rec {
-  name = pname;
+  name = hover.name;
   targetPkgs = pkgs: [
     binutils
     dejavu_fonts
