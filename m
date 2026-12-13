From: "Karun Sandhu" <karun@sndh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] planify: add MrSom3body as a maintainer
Date: Sun, 13 Dec 2026 15:36:40 +0000
Message-ID: <601898.patch.fac113d61e13@nixpkgs.nixlore.dev>
In-Reply-To: <601898@nixpkgs.nixlore.dev>
References: <601898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601898/commits/fac113d61e135ad499d4a5275a742f042837ce3f
X-GitHub-Login: MrSom3body
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/planify/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pl/planify/package.nix b/pkgs/by-name/pl/planify/package.nix
index 4f79ed69e3dd..b1d3e1d6b662 100644
--- a/pkgs/by-name/pl/planify/package.nix
+++ b/pkgs/by-name/pl/planify/package.nix
@@ -83,6 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/alainm23/planify";
     license = lib.licenses.gpl3Plus;
     teams = [ lib.teams.pantheon ];
+    maintainers = [ lib.maintainers.MrSom3body ];
     platforms = lib.platforms.linux;
     mainProgram = "io.github.alainm23.planify";
   };
