From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] mate-panel: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:03:40 +0000
Message-ID: <598335.patch.db5152c0c5f4@nixpkgs.nixlore.dev>
In-Reply-To: <598335@nixpkgs.nixlore.dev>
References: <598335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598335/commits/db5152c0c5f46c9e000da0a72b72c09b87aa4d23
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206150340.WIZLRRF4est31wg5eTDs6k4ABobqK5QBPXEroBCtAxo@z>

---
 pkgs/by-name/ma/mate-panel/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ma/mate-panel/package.nix b/pkgs/by-name/ma/mate-panel/package.nix
index b7254ad1181b..bfa6c886474e 100644
--- a/pkgs/by-name/ma/mate-panel/package.nix
+++ b/pkgs/by-name/ma/mate-panel/package.nix
@@ -45,6 +45,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-8GS6JY5kS2YKscItAo8dzudgkZeG51JsSBUj0EfLiZQ=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoconf-archive
     autoreconfHook
