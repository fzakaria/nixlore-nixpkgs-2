From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] ocamlPackages.cmdliner: enable strictDeps
Date: Sun, 13 Dec 2026 20:29:22 +0000
Message-ID: <602004.patch.7c1130603415@nixpkgs.nixlore.dev>
In-Reply-To: <602004@nixpkgs.nixlore.dev>
References: <602004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602004/commits/7c1130603415767dfa2ccb4ad0682104b1fd7fbb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/cmdliner/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ocaml-modules/cmdliner/default.nix b/pkgs/development/ocaml-modules/cmdliner/default.nix
index fe17d9d50d5f..a44f57cfb1f6 100644
--- a/pkgs/development/ocaml-modules/cmdliner/default.nix
+++ b/pkgs/development/ocaml-modules/cmdliner/default.nix
@@ -22,6 +22,7 @@ stdenv.mkDerivation {
   };
 
   nativeBuildInputs = [ ocaml ];
+  strictDeps = true;
 
   makeFlags = [ "PREFIX=$(out)" ];
   installTargets = "install install-doc";
