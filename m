From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] foremost: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:21:07 +0000
Message-ID: <601779.patch.f65ac990bb1d@nixpkgs.nixlore.dev>
In-Reply-To: <601779@nixpkgs.nixlore.dev>
References: <601779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601779/commits/f65ac990bb1dae4a35f5c24892e150f8c7041771
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foremost/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fo/foremost/package.nix b/pkgs/by-name/fo/foremost/package.nix
index a7dd3bcd0f56..e537682c956d 100644
--- a/pkgs/by-name/fo/foremost/package.nix
+++ b/pkgs/by-name/fo/foremost/package.nix
@@ -12,6 +12,8 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0d2zxw0ijg8cd3ksgm8cf8jg128zr5x7z779jar90g9f47pm882h";
     url = "https://foremost.sourceforge.net/pkg/foremost-${finalAttrs.version}.tar.gz";
   };
+  strictDeps = true;
+  __structuredAttrs = true;
 
   patches = [ ./makefile.patch ];
 
