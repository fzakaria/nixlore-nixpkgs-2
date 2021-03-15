From: "Pablo Ovelleiro Corral" <github@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] fix license for asciinema-player
Date: Mon, 15 Mar 2021 15:12:24 +0000
Message-ID: <116429.patch.ba92117b141e@nixpkgs.nixlore.dev>
In-Reply-To: <116429@nixpkgs.nixlore.dev>
References: <116429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116429/commits/ba92117b141e49113cc6682bac183298d5fa07a2
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xstatic-asciinema-player/default.nix         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/xstatic-asciinema-player/default.nix b/pkgs/development/python-modules/xstatic-asciinema-player/default.nix
index bf5266c20ed0..e6b2b6fb3531 100644
--- a/pkgs/development/python-modules/xstatic-asciinema-player/default.nix
+++ b/pkgs/development/python-modules/xstatic-asciinema-player/default.nix
@@ -19,6 +19,6 @@ buildPythonPackage rec {
       that you can use on your website by simply adding <asciinema-player> tag
     '';
     homepage = "https://github.com/asciinema/asciinema-player";
-    license = lib.licenses.apache;
+    license = lib.licenses.asl20;
   };
 }
