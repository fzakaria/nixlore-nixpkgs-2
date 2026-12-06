From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] mate-panel-with-applets: enable strictDeps
Date: Sun, 06 Dec 2026 15:03:41 +0000
Message-ID: <598335.patch.a46caaa8c3ed@nixpkgs.nixlore.dev>
In-Reply-To: <598335@nixpkgs.nixlore.dev>
References: <598335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598335/commits/a46caaa8c3eda627ebfbcc24aa8d0c633ebf4527
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206150341.JD94041kBheiu17jmBotcuwrWA8pz51CWKRH2m4q9gI@z>

---
 pkgs/by-name/ma/mate-panel-with-applets/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/mate-panel-with-applets/package.nix b/pkgs/by-name/ma/mate-panel-with-applets/package.nix
index e5d5031ff9c9..11a7d0ab476e 100644
--- a/pkgs/by-name/ma/mate-panel-with-applets/package.nix
+++ b/pkgs/by-name/ma/mate-panel-with-applets/package.nix
@@ -44,6 +44,8 @@ stdenv.mkDerivation {
   ]
   ++ selectedApplets;
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     glib
     wrapGAppsHook3
