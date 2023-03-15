From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] offpunk: 1.9 -> 1.9.1
Date: Wed, 15 Mar 2023 11:22:46 +0000
Message-ID: <221305.patch.5d29b88c2fc2@nixpkgs.nixlore.dev>
In-Reply-To: <221305@nixpkgs.nixlore.dev>
References: <221305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221305/commits/5d29b88c2fc26cbd27485e8fb678027d1af7111f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/offpunk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/offpunk/default.nix b/pkgs/applications/networking/browsers/offpunk/default.nix
index 6945ce5245a2..8ba8c95e9a9b 100644
--- a/pkgs/applications/networking/browsers/offpunk/default.nix
+++ b/pkgs/applications/networking/browsers/offpunk/default.nix
@@ -32,13 +32,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "offpunk";
-  version = "1.9";
+  version = "1.9.1";
 
   src = fetchFromSourcehut {
     owner = "~lioploum";
     repo = "offpunk";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-sxX4/7jbNbLwHVfE1lDtjr/luby5zAf6Hy1RcwXZLBA=";
+    sha256 = "sha256-qBuDamIkz7aUpcVVZOadGATsk8Nx9TqTwwxHSu1HEYE=";
   };
 
   nativeBuildInputs = [ makeWrapper installShellFiles ];
