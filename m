From: "NotAShelf" <itsashelf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ani-cli: 3.4 -> 4.0
Date: Mon, 30 Jan 2023 12:08:26 +0000
Message-ID: <213568.patch.efbf4049bb37@nixpkgs.nixlore.dev>
In-Reply-To: <213568@nixpkgs.nixlore.dev>
References: <213568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213568/commits/efbf4049bb375ad5f70fa5d65fb254f4e8296435
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/ani-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
index 07a0a5803ca0..86089098f657 100644
--- a/pkgs/applications/video/ani-cli/default.nix
+++ b/pkgs/applications/video/ani-cli/default.nix
@@ -12,11 +12,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "ani-cli";
-  version = "3.4";
+  version = "4.0";
 
   src = fetchFromGitHub {
     owner = "pystardust";
-    repo = "ani-cli";
+    repo = "${pname}";
     rev = "v${version}";
     sha256 = "sha256-Xb7MNL7YKbvyRR5ZppUfCYeYpjNAiJWNOjIFk5fUvpY=";
   };
