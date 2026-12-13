From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dealii: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:33:33 +0000
Message-ID: <602055.patch.d53a3c0c1944@nixpkgs.nixlore.dev>
In-Reply-To: <602055@nixpkgs.nixlore.dev>
References: <602055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602055/commits/d53a3c0c19440d7e4138a5936b4d2b1570b6bf26
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dealii/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/de/dealii/package.nix b/pkgs/by-name/de/dealii/package.nix
index 7bb66e30625f..b2927f8c21a9 100644
--- a/pkgs/by-name/de/dealii/package.nix
+++ b/pkgs/by-name/de/dealii/package.nix
@@ -17,6 +17,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-TivjhIy2IVcyQqS42d7Tnp2pFnrD0UWa9RLgRHUnIFc=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [ boost ];
