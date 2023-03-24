From: "Mathieu Rene" <mathieu.rene@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] minidsp: add mrene as maintainer
Date: Fri, 24 Mar 2023 22:23:30 +0000
Message-ID: <222962.patch.b6b4543bc444@nixpkgs.nixlore.dev>
In-Reply-To: <222962@nixpkgs.nixlore.dev>
References: <222962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222962/commits/b6b4543bc444bf588bf03673f6cc33b36f9deba5
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/minidsp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/minidsp/default.nix b/pkgs/applications/audio/minidsp/default.nix
index bccd3dd157f3..5c3da313e3c4 100644
--- a/pkgs/applications/audio/minidsp/default.nix
+++ b/pkgs/applications/audio/minidsp/default.nix
@@ -35,6 +35,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/mrene/minidsp-rs";
     license = licenses.asl20;
     platforms = platforms.linux ++ platforms.darwin;
-    maintainers = [maintainers.adamcstephens];
+    maintainers = [maintainers.adamcstephens maintainers.mrene];
   };
 }
