From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hello: add invalid sourceProvenance
Date: Sun, 03 Jul 2022 18:37:05 +0000
Message-ID: <180036.patch.d2afb5443bd0@nixpkgs.nixlore.dev>
In-Reply-To: <180036@nixpkgs.nixlore.dev>
References: <180036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180036/commits/d2afb5443bd0a4228f3490086fb89f727f5a6a7e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/hello/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/hello/default.nix b/pkgs/applications/misc/hello/default.nix
index c82de2ae0277..cc9a03b8ac6d 100644
--- a/pkgs/applications/misc/hello/default.nix
+++ b/pkgs/applications/misc/hello/default.nix
@@ -39,6 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.gnu.org/software/hello/manual/";
     changelog = "https://git.savannah.gnu.org/cgit/hello.git/plain/NEWS?h=v${finalAttrs.version}";
     license = licenses.gpl3Plus;
+    sourceProvenance = lib.sourceType.fromSource;
     maintainers = [ maintainers.eelco ];
     platforms = platforms.all;
   };
