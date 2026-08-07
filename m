From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] tome2: fix version date
Date: Fri, 07 Aug 2026 01:27:19 +0000
Message-ID: <550063.patch.cabbef570210@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/cabbef570210b61c9a29b801bf9b31b479cab0c6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tome2/tome2/commit/3892fbcb1c2446afcb0c34f59e2a24f78ae672c4 was made at 2025-02-27
---
 pkgs/by-name/to/tome2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/tome2/package.nix b/pkgs/by-name/to/tome2/package.nix
index 4b2ce79a258b..0f38c0f00fd7 100644
--- a/pkgs/by-name/to/tome2/package.nix
+++ b/pkgs/by-name/to/tome2/package.nix
@@ -30,7 +30,7 @@ let
 in
 stdenv.mkDerivation {
   inherit pname;
-  version = "2.4-unstable-2025-02-17";
+  version = "2.4-unstable-2025-02-27";
 
   src = fetchFromGitHub {
     owner = "tome2";
