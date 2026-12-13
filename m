From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] flowtime: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:02:54 +0000
Message-ID: <601767.patch.b92ac10a8ed4@nixpkgs.nixlore.dev>
In-Reply-To: <601767@nixpkgs.nixlore.dev>
References: <601767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601767/commits/b92ac10a8ed4339c1ed57347100ae44812401cf6
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flowtime/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fl/flowtime/package.nix b/pkgs/by-name/fl/flowtime/package.nix
index 2075ccabce59..64fa90b02e73 100644
--- a/pkgs/by-name/fl/flowtime/package.nix
+++ b/pkgs/by-name/fl/flowtime/package.nix
@@ -27,6 +27,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-J0Pscv0ZOpA/LV2mPTLOmDPQpfZhizTghatGnrJHToE=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     blueprint-compiler
     desktop-file-utils
