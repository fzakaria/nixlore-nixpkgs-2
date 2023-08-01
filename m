From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openttd-jgrpp: override meta.homepage and meta.changelog
Date: Tue, 01 Aug 2023 09:51:22 +0000
Message-ID: <246532.patch.000bb3038f77@nixpkgs.nixlore.dev>
In-Reply-To: <246532@nixpkgs.nixlore.dev>
References: <246532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246532/commits/000bb3038f7713d23bc511aebc9e1ef06b085ef4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openttd/jgrpp.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/games/openttd/jgrpp.nix b/pkgs/games/openttd/jgrpp.nix
index 633854145ebc..da113ed1afc2 100644
--- a/pkgs/games/openttd/jgrpp.nix
+++ b/pkgs/games/openttd/jgrpp.nix
@@ -12,4 +12,10 @@ openttd.overrideAttrs (oldAttrs: rec {
   };
 
   buildInputs = oldAttrs.buildInputs ++ [ zstd ];
+
+  meta = {
+    homepage = "https://github.com/JGRennison/OpenTTD-patches";
+    changelog = "https://github.com/JGRennison/OpenTTD-patches/blob/jgrpp-${version}/jgrpp-changelog.md";
+  };
+
 })
