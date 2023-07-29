From: "hulr" <hulr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thonny: 4.0.2 -> 4.1.1
Date: Sat, 29 Jul 2023 18:57:36 +0000
Message-ID: <246089.patch.bc268c2946a3@nixpkgs.nixlore.dev>
In-Reply-To: <246089@nixpkgs.nixlore.dev>
References: <246089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246089/commits/bc268c2946a39cdb24c7c4c440d791058cec52a3
X-GitHub-Login: hulr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/thonny/thonny/releases/tag/v4.1.1
---
 pkgs/applications/editors/thonny/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/thonny/default.nix b/pkgs/applications/editors/thonny/default.nix
index a6d698b65a13..0ef9ac66ecc9 100644
--- a/pkgs/applications/editors/thonny/default.nix
+++ b/pkgs/applications/editors/thonny/default.nix
@@ -4,13 +4,13 @@ with python3.pkgs;
 
 buildPythonApplication rec {
   pname = "thonny";
-  version = "4.0.2";
+  version = "4.1.1";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-TxfpzKAsU/5ble4VzJ+4pokCiyJsdisjmNwWfxOMKzE=";
+    hash = "sha256-DlizSm5cDvYXQ8Gok+W/RTSaAWJTkdyTQ4uewOiDVXg=";
   };
 
   nativeBuildInputs = [ copyDesktopItems ];
