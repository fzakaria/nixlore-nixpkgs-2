From: "Icy-Thought" <icy-thought@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluent-icon-theme: 2023-02-01 -> 2023-06-07
Date: Tue, 06 Jun 2023 20:09:54 +0000
Message-ID: <236335.patch.13182e662ab7@nixpkgs.nixlore.dev>
In-Reply-To: <236335@nixpkgs.nixlore.dev>
References: <236335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236335/commits/13182e662ab753c4f360dbb41693a257f66af48e
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/fluent-icon-theme/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/icons/fluent-icon-theme/default.nix b/pkgs/data/icons/fluent-icon-theme/default.nix
index 50c11d7b3a8c..6933a0ecb928 100644
--- a/pkgs/data/icons/fluent-icon-theme/default.nix
+++ b/pkgs/data/icons/fluent-icon-theme/default.nix
@@ -16,13 +16,13 @@ lib.checkListOfEnum "${pname}: available color variants" [ "standard" "green" "g
 
 stdenvNoCC.mkDerivation rec {
   inherit pname;
-  version = "2023-02-01";
+  version = "2023-06-07";
 
   src = fetchFromGitHub {
     owner = "vinceliuice";
     repo = pname;
     rev = version;
-    hash = "sha256-Plm05+5r6p9MabLmmh8kWitALGFalruBbhAgBhPCjRo=";
+    hash = "sha256-drEAjIY/lacqncSeVeNmeRX6v4PnLvGo66Na1fuFXRg=";
   };
 
   nativeBuildInputs = [ gtk3 jdupes ];
