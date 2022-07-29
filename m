From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mutt-wizard: 3.2.1 -> 3.3.1
Date: Fri, 29 Jul 2022 01:26:45 +0000
Message-ID: <183556.patch.aaaabcc9656e@nixpkgs.nixlore.dev>
In-Reply-To: <183556@nixpkgs.nixlore.dev>
References: <183556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183556/commits/aaaabcc9656eae24e0402eb402ae84b50c1f19e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mutt-wizard/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/mutt-wizard/default.nix b/pkgs/tools/misc/mutt-wizard/default.nix
index 1a63730d31e4..98c160768d98 100644
--- a/pkgs/tools/misc/mutt-wizard/default.nix
+++ b/pkgs/tools/misc/mutt-wizard/default.nix
@@ -5,13 +5,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "mutt-wizard";
-  version = "3.2.1";
+  version = "3.3.1";
 
   src = fetchFromGitHub {
     owner = "LukeSmithxyz";
     repo = "mutt-wizard";
     rev = "v${version}";
-    sha256 = "1m4s0vj57hh38rdgdc28p10vnsq80dh708imvdgxbj1i96nq41r8";
+    sha256 = "sha256-1/+awwoAqD8Xm3hULcbpeTaLOHVuYRA4PPr3cq5Gy20=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
