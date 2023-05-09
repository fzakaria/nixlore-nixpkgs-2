From: "K.B.Dharun Krishna" <kbdharunkrishna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] tldr/default.nix: update website link to main page, add kbdharun to package maintainers
Date: Tue, 09 May 2023 17:41:23 +0000
Message-ID: <230914.patch.51e2d742f4a6@nixpkgs.nixlore.dev>
In-Reply-To: <230914@nixpkgs.nixlore.dev>
References: <230914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230914/commits/51e2d742f4a6137eb30cfaadead7bfbd149fc093
X-GitHub-Login: kbdharun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tldr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/tldr/default.nix b/pkgs/tools/misc/tldr/default.nix
index 05dec3317b86..2b6af05ce28b 100644
--- a/pkgs/tools/misc/tldr/default.nix
+++ b/pkgs/tools/misc/tldr/default.nix
@@ -28,10 +28,10 @@ stdenv.mkDerivation rec {
       tldr pages gives common use cases for commands, so you don't need to hunt
       through a man page for the correct flags.
     '';
-    homepage = "https://tldr-pages.github.io";
+    homepage = "https://tldr.sh";
     changelog = "https://github.com/tldr-pages/tldr-c-client/blob/v${version}/CHANGELOG.md";
     license = licenses.mit;
-    maintainers = with maintainers; [ taeer carlosdagos ];
+    maintainers = with maintainers; [ taeer carlosdagos kbdharun];
     platforms = platforms.all;
   };
 }
