From: "WhiteBlackGoose" <wbg@angouri.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cli-visualizer: mainProgram added
Date: Thu, 08 Jun 2023 06:27:38 +0000
Message-ID: <236587.patch.b2ef3aa3bfcf@nixpkgs.nixlore.dev>
In-Reply-To: <236587@nixpkgs.nixlore.dev>
References: <236587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236587/commits/b2ef3aa3bfcf6afd39563e3df337fc28f899db0e
X-GitHub-Login: WhiteBlackGoose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/cli-visualizer/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/cli-visualizer/default.nix b/pkgs/applications/misc/cli-visualizer/default.nix
index 524f89855370..1559a5401ffa 100644
--- a/pkgs/applications/misc/cli-visualizer/default.nix
+++ b/pkgs/applications/misc/cli-visualizer/default.nix
@@ -32,5 +32,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.matthiasbeyer ];
     platforms = with lib.platforms; linux;
+    mainProgram = "vis";
   };
 }
