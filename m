From: "2gn" <101851090+2gn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Added description, downloadPage and homepage
Date: Tue, 10 May 2022 10:54:52 +0000
Message-ID: <172321.patch.77ffe0174bab@nixpkgs.nixlore.dev>
In-Reply-To: <172321@nixpkgs.nixlore.dev>
References: <172321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172321/commits/77ffe0174bab6051a19ec3f7f5970d0b6d24e71c
X-GitHub-Login: 2gn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

description, download page and homepage for platformio-ide for vscode.
---
 pkgs/applications/editors/vscode/extensions/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 9c48eab6cb8e..b08b42daef28 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1658,6 +1658,9 @@ let
           sha256 = "a4f3ee915d0b67f645a7943e3bb321b822b93f1d453f2d44373976d51a3b2850";
         };
         meta = {
+          description = "Professional collaborative platform for embedded development";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=platformio.platformio-ide";
+          homepage = "https://platformio.org/";
           license = lib.licenses.asl20;
         };
       };
