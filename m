From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] augustus: 2.0.1 -> 3.0.1
Date: Tue, 18 May 2021 00:47:52 +0000
Message-ID: <123427.patch.193a2a809101@nixpkgs.nixlore.dev>
In-Reply-To: <123427@nixpkgs.nixlore.dev>
References: <123427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123427/commits/193a2a809101b9154028163f4382991998a6f43a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/augustus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/augustus/default.nix b/pkgs/games/augustus/default.nix
index b7c2a0b79792..dd4622e17db8 100644
--- a/pkgs/games/augustus/default.nix
+++ b/pkgs/games/augustus/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "augustus";
-  version = "2.0.1";
+  version = "3.0.1";
 
   src = fetchFromGitHub {
     owner = "Keriew";
     repo = "augustus";
     rev = "v${version}";
-    sha256 = "0czazw8mc3fbvdazs2nzvgxd1dpzjc8z5fwiv89vv4nd7laz3jkj";
+    sha256 = "sha256-M9qS+EKfNtSiGQ4pRhXQDK2ldth1B7hJQRiqZTC39Q4=";
   };
 
   nativeBuildInputs = [ cmake ];
