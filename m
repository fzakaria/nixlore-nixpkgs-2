From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shell-genie: specify license
Date: Thu, 09 Mar 2023 08:47:31 +0000
Message-ID: <220306.patch.d6e52d26b092@nixpkgs.nixlore.dev>
In-Reply-To: <220306@nixpkgs.nixlore.dev>
References: <220306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220306/commits/d6e52d26b092036423beb029e67283e6fa9c4768
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/shell-genie/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/shell-genie/default.nix b/pkgs/applications/misc/shell-genie/default.nix
index 7225eb4c3fc0..d800a24ead2f 100644
--- a/pkgs/applications/misc/shell-genie/default.nix
+++ b/pkgs/applications/misc/shell-genie/default.nix
@@ -40,8 +40,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Describe your shell commands in natural language";
     homepage = "https://github.com/dylanjcastillo/shell-genie";
-    # https://github.com/dylanjcastillo/shell-genie/issues/3
-    license = licenses.unfree;
+    license = licenses.mit;
     maintainers = with maintainers; [ onny ];
   };
 }
