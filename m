From: =?utf-8?q?Florian_Str=C3=B6ger?= <florian@florianstroeger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helmsman: 3.4.4 -> 3.4.5
Date: Thu, 08 Oct 2020 06:41:30 +0000
Message-ID: <100011.patch.8b6687d2d4ad@nixpkgs.nixlore.dev>
In-Reply-To: <100011@nixpkgs.nixlore.dev>
References: <100011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100011/commits/8b6687d2d4ad296942c644b47600ca5596277342
X-GitHub-Login: Preisschild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/helmsman/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/helmsman/default.nix b/pkgs/applications/networking/cluster/helmsman/default.nix
index 19c7234e11b4..5e0a5249cc2e 100644
--- a/pkgs/applications/networking/cluster/helmsman/default.nix
+++ b/pkgs/applications/networking/cluster/helmsman/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "helmsman";
-  version = "3.4.4";
+  version = "3.4.5";
 
   src = fetchFromGitHub {
     owner = "Praqma";
     repo = "helmsman";
     rev = "v${version}";
-    sha256 = "01vjghak2szif0p82kall5jw7mbfh4fg7fcjkblmic7l0vlqhfac";
+    sha256 = "0hw2j8bfrlc73q5sxcsj3r2vcsl93cxszfky0svafzgr0a9rnn6z";
   };
 
   vendorSha256 = "05vnysr5r3hbayss1pyifgp989kjw81h95iack8ady62k6ys5njl";
