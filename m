From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qdigidoc: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 20:59:59 +0000
Message-ID: <602034.patch.9bb4d3d1fcec@nixpkgs.nixlore.dev>
In-Reply-To: <602034@nixpkgs.nixlore.dev>
References: <602034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602034/commits/9bb4d3d1fcec2f6a2e88259f4e2be1970a58d474
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qd/qdigidoc/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/qd/qdigidoc/package.nix b/pkgs/by-name/qd/qdigidoc/package.nix
index 974028a48e1d..fc39b4bfa62f 100644
--- a/pkgs/by-name/qd/qdigidoc/package.nix
+++ b/pkgs/by-name/qd/qdigidoc/package.nix
@@ -26,6 +26,9 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     gettext
