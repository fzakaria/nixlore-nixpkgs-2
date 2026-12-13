From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] engrampa: 1.28.5 -> 1.28.7
Date: Sun, 13 Dec 2026 06:36:26 +0000
Message-ID: <601712.patch.71a0279ca03a@nixpkgs.nixlore.dev>
In-Reply-To: <601712@nixpkgs.nixlore.dev>
References: <601712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601712/commits/71a0279ca03a86863cd0007e7457c2d7666185a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213063626.AdBpqTZfeCWJC9ArqgQySKw8Y5J66fpAPJerljEM3rU@z>

---
 pkgs/by-name/en/engrampa/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/engrampa/package.nix b/pkgs/by-name/en/engrampa/package.nix
index c72e6e3b4228..686a08f7a5e0 100644
--- a/pkgs/by-name/en/engrampa/package.nix
+++ b/pkgs/by-name/en/engrampa/package.nix
@@ -24,14 +24,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "engrampa";
-  version = "1.28.5";
+  version = "1.28.7";
 
   src = fetchFromGitHub {
     owner = "mate-desktop";
     repo = "engrampa";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-v23uDb9WC7t0fIAGK20z+7I3NzbgWPH+POuE28jBfSk=";
+    hash = "sha256-QwO5KO1zRuN3HM8f71N1xqooN+aoK1pM27LfAuPkNbI=";
   };
 
   nativeBuildInputs = [
