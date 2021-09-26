From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs.pkgs.bqn-mode: 2021-09-15 -> 2021-09-26
Date: Sun, 26 Sep 2021 14:47:54 +0000
Message-ID: <139540.patch.8532c5f29b6d@nixpkgs.nixlore.dev>
In-Reply-To: <139540@nixpkgs.nixlore.dev>
References: <139540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139540/commits/8532c5f29b6dcaece2a79f9f4c690bf2b2eb85df
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/bqn-mode/default.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/bqn-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/bqn-mode/default.nix
index a12eee62fecd..24a6e4f344e2 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/bqn-mode/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/bqn-mode/default.nix
@@ -5,13 +5,13 @@
 
 trivialBuild {
   pname = "bqn-mode";
-  version = "0.0.0+unstable=-2021-09-15";
+  version = "0.0.0+unstable=2021-09-26";
 
   src = fetchFromGitHub {
     owner = "mlochbaum";
     repo = "BQN";
-    rev = "fb6ec1d8b083cd2b335828ae22e978b1b13986fa";
-    hash = "sha256-57ryT5gb7hToAJOiGjjgU87rmlswjPK9tV1iQzJ4C0Y=";
+    rev = "97cbdc67fe6a9652c42daefadd658cc41c1e5ae3";
+    sha256 = "09nmsl7gzyi56g0x459a6571c8nsafl0g350m0hk1vy2gpg6yq0p";
   };
 
   postUnpack = ''
