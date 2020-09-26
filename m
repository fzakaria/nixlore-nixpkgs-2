From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwsafe: 3.52.0 -> 3.53.0
Date: Sat, 26 Sep 2020 09:55:45 +0000
Message-ID: <98841.patch.70c76eb3768e@nixpkgs.nixlore.dev>
In-Reply-To: <98841@nixpkgs.nixlore.dev>
References: <98841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98841/commits/70c76eb3768e5c89c3838ddccadb2a9b82c52485
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pwsafe/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/pwsafe/default.nix b/pkgs/applications/misc/pwsafe/default.nix
index 43197c6bf276..26bc6cc0a0bb 100644
--- a/pkgs/applications/misc/pwsafe/default.nix
+++ b/pkgs/applications/misc/pwsafe/default.nix
@@ -6,16 +6,16 @@
 
 stdenv.mkDerivation rec {
   pname = "pwsafe";
-  version = "3.52.0";
+  version = "3.53.0";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "${version}";
-    sha256 = "1ka7xsl63v0559fzf3pwc1iqr37gwr4vq5iaxa2hzar2g28hsxvh";
+    sha256 = "0nh5jnf5yls2qv5hpfhm6i854zsknyh7d93c987a0cg14sg820fv";
   };
 
-  nativeBuildInputs = [ 
+  nativeBuildInputs = [
     cmake gettext perl pkgconfig zip
   ];
   buildInputs = [
