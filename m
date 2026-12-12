From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] qdigidoc: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:33:28 +0000
Message-ID: <601560.patch.fe2705c46a8b@nixpkgs.nixlore.dev>
In-Reply-To: <601560@nixpkgs.nixlore.dev>
References: <601560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601560/commits/fe2705c46a8bbab8a03b54e14f0f4c3be69b718b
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
