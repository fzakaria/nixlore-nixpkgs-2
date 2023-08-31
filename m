From: "Valter Nazianzeno" <manipuladordedados@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Fix 3
Date: Thu, 31 Aug 2023 19:52:09 +0000
Message-ID: <252630.patch.14d30deaa277@nixpkgs.nixlore.dev>
In-Reply-To: <252630@nixpkgs.nixlore.dev>
References: <252630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252630/commits/14d30deaa27763a085b259cc11d699361fd1300e
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/emilua/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
index 8e514e6facbf1..d818c26933ad0 100644
--- a/pkgs/development/interpreters/emilua/default.nix
+++ b/pkgs/development/interpreters/emilua/default.nix
@@ -104,7 +104,7 @@ stdenv.mkDerivation rec {
   cd ..
   '';
 
-  meta = with lib; = {
+  meta = with lib; {
     description = "Lua execution engine";
     homepage = "https://gitlab.com/emilua/emilua";
     license = licenses.boost;
