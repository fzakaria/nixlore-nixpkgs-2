From: "name_snrl" <Demogorgon-74@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] where-is-my-sddm-theme: 1.3.0 -> 1.5.0
Date: Fri, 01 Sep 2023 07:47:25 +0000
Message-ID: <252722.patch.2152e273c7bb@nixpkgs.nixlore.dev>
In-Reply-To: <252722@nixpkgs.nixlore.dev>
References: <252722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252722/commits/2152e273c7bbc100299c3136aad8058e8da62fcc
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/where-is-my-sddm-theme/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/themes/where-is-my-sddm-theme/default.nix b/pkgs/data/themes/where-is-my-sddm-theme/default.nix
index 7a683093614c4..8151ca0cc1333 100644
--- a/pkgs/data/themes/where-is-my-sddm-theme/default.nix
+++ b/pkgs/data/themes/where-is-my-sddm-theme/default.nix
@@ -23,13 +23,13 @@ in
 
 stdenvNoCC.mkDerivation rec {
   pname = "where-is-my-sddm-theme";
-  version = "1.3.0";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "stepanzubkov";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-40XTihp3hYbXzXSmgrmFCQjZUBkDi/NLiGQEs5ZmRIg=";
+    hash = "sha256-kW6W8DELi9Xqn9xWLlcKmxk4tO5FKdApaYTZimQ+7B0=";
   };
 
   propagatedUserEnvPkgs = [ qtgraphicaleffects ];
