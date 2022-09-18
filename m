From: "Ignacio Tartavull" <tartavull@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/applications/editors/hmm/default.nix
Date: Sun, 18 Sep 2022 18:04:47 +0000
Message-ID: <191826.patch.7c4010fc86b4@nixpkgs.nixlore.dev>
In-Reply-To: <191826@nixpkgs.nixlore.dev>
References: <191826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191826/commits/7c4010fc86b4ce40e532d81b65facbeae0c049f3
X-GitHub-Login: tartavull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: cafkafk <89321978+cafkafk@users.noreply.github.com>
---
 pkgs/applications/editors/hmm/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/hmm/default.nix b/pkgs/applications/editors/hmm/default.nix
index 2e10133c83b0..07443ea06c5b 100644
--- a/pkgs/applications/editors/hmm/default.nix
+++ b/pkgs/applications/editors/hmm/default.nix
@@ -10,9 +10,11 @@
 stdenv.mkDerivation rec {
   name = "h-m-m";
 
-  src = builtins.fetchGit {
-    url = "https://github.com/nadrad/h-m-m.git";
+  src = fetchFromGitHub {
+    owner = "nadrad";
+    repo = "h-m-m";
     rev = "ecf74433844e5542f78f64f8a79807818743adff";
+    sha256 = "sha256-xxxxvT271ASEk1MFZQ/TPdIsDxbGZUCkde4nmKpVQCU=";
   };
   nativeBuildInputs = [ makeWrapper ];
 
