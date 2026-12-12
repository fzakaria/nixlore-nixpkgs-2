From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] design: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:39:28 +0000
Message-ID: <601564.patch.8d201d95cd60@nixpkgs.nixlore.dev>
In-Reply-To: <601564@nixpkgs.nixlore.dev>
References: <601564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601564/commits/8d201d95cd60ace389fa2fb72169f7e2f50dbc75
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/design/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/de/design/package.nix b/pkgs/by-name/de/design/package.nix
index 0c18480cc07d..44d80c2f9b5a 100644
--- a/pkgs/by-name/de/design/package.nix
+++ b/pkgs/by-name/de/design/package.nix
@@ -26,6 +26,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-xLARmvqJUxVjHHeak/BrpfIe18KCy9++8HRjOFjwE7I=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     appstream-glib
     blueprint-compiler
