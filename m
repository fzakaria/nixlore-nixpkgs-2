From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] contour: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:54:40 +0000
Message-ID: <601574.patch.4c9b0767211a@nixpkgs.nixlore.dev>
In-Reply-To: <601574@nixpkgs.nixlore.dev>
References: <601574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601574/commits/4c9b0767211a78fca776d57a37343e956c2bbf9e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/contour/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/co/contour/package.nix b/pkgs/by-name/co/contour/package.nix
index 651212d65963..2ded1c6524ee 100644
--- a/pkgs/by-name/co/contour/package.nix
+++ b/pkgs/by-name/co/contour/package.nix
@@ -65,6 +65,9 @@ stdenv.mkDerivation (finalAttrs: {
     "terminfo"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
