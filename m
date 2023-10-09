From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lxd-ui: use correct ref format in src block
Date: Mon, 09 Oct 2023 18:05:40 +0000
Message-ID: <260036.patch.647bf34a6500@nixpkgs.nixlore.dev>
In-Reply-To: <260036@nixpkgs.nixlore.dev>
References: <260036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260036/commits/647bf34a6500d435266f0038ad2929babcb4ca0b
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Adam C Stephens <2071575+adamcstephens@users.noreply.github.com>
---
 pkgs/tools/admin/lxd/ui.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/lxd/ui.nix b/pkgs/tools/admin/lxd/ui.nix
index d266705bf014..b0582ef99969 100644
--- a/pkgs/tools/admin/lxd/ui.nix
+++ b/pkgs/tools/admin/lxd/ui.nix
@@ -11,7 +11,7 @@ mkYarnPackage rec {
   src = fetchFromGitHub {
     owner = "canonical";
     repo = "lxd-ui";
-    rev = "0.2";
+    rev = "refs/tags/${version}";
     sha256 = "sha256-DygWNktangFlAqinBm6wWsRLGmX6yjhmRJ2iU0yjcgk=";
   };
 
