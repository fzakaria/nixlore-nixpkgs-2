From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5.kweathercore: 0.5 -> 21.05
Date: Fri, 10 Dec 2021 08:33:09 +0000
Message-ID: <150010.patch.7ea978a0c88e@nixpkgs.nixlore.dev>
In-Reply-To: <150010@nixpkgs.nixlore.dev>
References: <150010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150010/commits/7ea978a0c88e15b6b65260bf8f7bab92fbc8aba4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kweathercore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/kweathercore/default.nix b/pkgs/development/libraries/kweathercore/default.nix
index f3617059f1e7..20323ee6ff98 100644
--- a/pkgs/development/libraries/kweathercore/default.nix
+++ b/pkgs/development/libraries/kweathercore/default.nix
@@ -8,14 +8,14 @@
 
 mkDerivation rec {
   pname = "kweathercore";
-  version = "0.5";
+  version = "21.05";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "libraries";
     repo = pname;
     rev = "v${version}";
-    sha256 = "08ipabskhsbspkzzdlpwl89r070q8d0vc9500ma6d5i9fnpmkz6d";
+    sha256 = "sha256-OAJUtOcs9JJdeOdlkqDch4A4ew3qLK1N12p592e9gn0=";
   };
 
   buildInputs = [
