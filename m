From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] sticky-notes: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:02:56 +0000
Message-ID: <601767.patch.7db1eab05776@nixpkgs.nixlore.dev>
In-Reply-To: <601767@nixpkgs.nixlore.dev>
References: <601767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601767/commits/7db1eab05776302432bfd2b9aa4527e9ae1666c5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/sticky-notes/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/st/sticky-notes/package.nix b/pkgs/by-name/st/sticky-notes/package.nix
index abf20614b878..ee9793dc3640 100644
--- a/pkgs/by-name/st/sticky-notes/package.nix
+++ b/pkgs/by-name/st/sticky-notes/package.nix
@@ -32,6 +32,9 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     desktop-file-utils
     gobject-introspection
