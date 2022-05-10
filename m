From: "2gn" <101851090+2gn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/5]_Deleted_=E2=80=9CbuildInputs=E2=80=9D?=
Date: Tue, 10 May 2022 10:54:51 +0000
Message-ID: <172321.patch.68965223e992@nixpkgs.nixlore.dev>
In-Reply-To: <172321@nixpkgs.nixlore.dev>
References: <172321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172321/commits/68965223e9920247bd0b7a9fe070a3cff3b49fda
X-GitHub-Login: 2gn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works without the line.
---
 pkgs/applications/editors/vscode/extensions/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index cfa801eb3242..9c48eab6cb8e 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1657,7 +1657,6 @@ let
           version = "2.4.3";
           sha256 = "a4f3ee915d0b67f645a7943e3bb321b822b93f1d453f2d44373976d51a3b2850";
         };
-        buildInputs = [];
         meta = {
           license = lib.licenses.asl20;
         };
