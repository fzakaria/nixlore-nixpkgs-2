From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] edgetx: enable strictDeps
Date: Sat, 12 Dec 2026 23:00:44 +0000
Message-ID: <601578.patch.6fbf2c2cc0fa@nixpkgs.nixlore.dev>
In-Reply-To: <601578@nixpkgs.nixlore.dev>
References: <601578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601578/commits/6fbf2c2cc0fac732a31641f7da9dc8aa9fd3f901
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edgetx/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ed/edgetx/package.nix b/pkgs/by-name/ed/edgetx/package.nix
index 7dcfd925b76f..cc11fea2a9ef 100644
--- a/pkgs/by-name/ed/edgetx/package.nix
+++ b/pkgs/by-name/ed/edgetx/package.nix
@@ -60,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-LTvqy9J7isSyyqxUTiy3zxnWl3hgbQDTgVHCz/35l5Y=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
     ninja
