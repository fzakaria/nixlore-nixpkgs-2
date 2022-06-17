From: "Jen-Chieh Shen" <jcs090218@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Fix name
Date: Fri, 17 Jun 2022 18:20:27 +0000
Message-ID: <178053.patch.18ce301f7bcf@nixpkgs.nixlore.dev>
In-Reply-To: <178053@nixpkgs.nixlore.dev>
References: <178053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178053/commits/18ce301f7bcf17d60331105e0ef6b314e8bec731
X-GitHub-Login: jcs090218
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/eask/default.nix  | 2 +-
 pkgs/development/tools/eask/package.json | 3 +++
 2 files changed, 4 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/tools/eask/package.json

diff --git a/pkgs/development/tools/eask/default.nix b/pkgs/development/tools/eask/default.nix
index a371b5652f4a..0632982390ff 100644
--- a/pkgs/development/tools/eask/default.nix
+++ b/pkgs/development/tools/eask/default.nix
@@ -7,7 +7,7 @@ let
   };
 in
 nodePackages.eask.override {
-  name = "cz-cli";
+  name = "eask";
   meta = with lib; {
     description = "Command-line tool for building and testing Emacs Lisp packages";
     homepage = "https://emacs-eask.github.io/";
diff --git a/pkgs/development/tools/eask/package.json b/pkgs/development/tools/eask/package.json
new file mode 100644
index 000000000000..cc1fa549192f
--- /dev/null
+++ b/pkgs/development/tools/eask/package.json
@@ -0,0 +1,3 @@
+[
+  "@emacs-eask/eask"
+]
