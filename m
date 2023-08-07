From: "Icy-Thought" <icy-thought@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] yarn: adding missing `meta.mainProgram`
Date: Mon, 07 Aug 2023 20:39:04 +0000
Message-ID: <247813.patch.a2190cfc49bd@nixpkgs.nixlore.dev>
In-Reply-To: <247813@nixpkgs.nixlore.dev>
References: <247813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247813/commits/a2190cfc49bd95e7cb3045f143ce078cd6a218c4
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yarn/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/yarn/default.nix b/pkgs/development/tools/yarn/default.nix
index f642b22ef279..330212545020 100644
--- a/pkgs/development/tools/yarn/default.nix
+++ b/pkgs/development/tools/yarn/default.nix
@@ -36,5 +36,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     license = licenses.bsd2;
     maintainers = with maintainers; [ offline screendriver marsam ];
     platforms = nodejs.meta.platforms;
+    mainProgram = "yarn";
   };
 })
