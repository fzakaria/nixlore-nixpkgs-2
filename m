From: "Cyril Cohen" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/coq-modules/mathcomp/default.nix
Date: Mon, 08 Mar 2021 13:40:27 +0000
Message-ID: <115417.patch.4279ef0e9fc4@nixpkgs.nixlore.dev>
In-Reply-To: <115417@nixpkgs.nixlore.dev>
References: <115417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115417/commits/4279ef0e9fc4e8d7127d3b08e7501cbbdf3aa55c
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/coq-modules/mathcomp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/mathcomp/default.nix b/pkgs/development/coq-modules/mathcomp/default.nix
index dea7f069f0a0..ab8e2be4db65 100644
--- a/pkgs/development/coq-modules/mathcomp/default.nix
+++ b/pkgs/development/coq-modules/mathcomp/default.nix
@@ -84,7 +84,7 @@ let
               };
             postBuild = ''
               cp -rf _build_doc/* .
-              rm -rf _build_doc
+              rm -r _build_doc
             '';
             postInstall =
               let tgt = "$out/share/coq/${coq.coq-version}/"; in
