From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddnet: 15.8.1 -> 15.9
Date: Wed, 16 Feb 2022 04:30:11 +0000
Message-ID: <160262.patch.ed9a8cc13254@nixpkgs.nixlore.dev>
In-Reply-To: <160262@nixpkgs.nixlore.dev>
References: <160262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160262/commits/ed9a8cc1325458c711a26f317732cb3e87ec6b7c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ddnet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/ddnet/default.nix b/pkgs/games/ddnet/default.nix
index 7f0f50881768..9d902d8e2eb8 100644
--- a/pkgs/games/ddnet/default.nix
+++ b/pkgs/games/ddnet/default.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ddnet";
-  version = "15.8.1";
+  version = "15.9";
 
   src = fetchFromGitHub {
     owner = "ddnet";
     repo = pname;
     rev = version;
-    sha256 = "sha256-ZxLaGAKBACR65CRCjt3NPSjMNm7GQkESxF6sLv3q4lQ=";
+    sha256 = "sha256-AAGnxGrfNugzhZwaE4MJajjnX5ChZrg+LlGOuCRWYJ4=";
   };
 
   nativeBuildInputs = [ cmake ninja pkg-config ];
