From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] radare2: add changelog to meta
Date: Wed, 15 Mar 2023 08:23:50 +0000
Message-ID: <221283.patch.73cc4c23e090@nixpkgs.nixlore.dev>
In-Reply-To: <221283@nixpkgs.nixlore.dev>
References: <221283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221283/commits/73cc4c23e090e4311e3913e8c639bc4a1b4c9b53
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/radare2/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/analysis/radare2/default.nix b/pkgs/development/tools/analysis/radare2/default.nix
index 2a79802d123c..cbd6a564391b 100644
--- a/pkgs/development/tools/analysis/radare2/default.nix
+++ b/pkgs/development/tools/analysis/radare2/default.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "radare";
     repo = "radare2";
-    rev = version;
+    rev = "refs/tags/${version}";
     hash = "sha256-Fbluq3Q/BgPwTVNKW28FJL+Ok46hDiBjwFt6KwN4anc=";
   };
 
@@ -110,6 +110,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "UNIX-like reverse engineering framework and command-line tools";
     homepage = "https://radare.org";
+    changelog = "https://github.com/radareorg/radare2/releases/tag/${version}";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ azahi raskin makefu mic92 arkivm ];
     platforms = platforms.unix;
