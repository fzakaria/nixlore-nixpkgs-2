From: "Trolli Schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] code style adjustment
Date: Mon, 21 Jun 2021 23:59:51 +0000
Message-ID: <127728.patch.78136a9c1633@nixpkgs.nixlore.dev>
In-Reply-To: <127728@nixpkgs.nixlore.dev>
References: <127728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127728/commits/78136a9c1633130b4d49e2c499cc01b46870893a
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/kde/kmail.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/kde/kmail.nix b/pkgs/applications/kde/kmail.nix
index 578033d91fd0..8edb544b48a8 100644
--- a/pkgs/applications/kde/kmail.nix
+++ b/pkgs/applications/kde/kmail.nix
@@ -93,8 +93,7 @@ mkDerivation {
     qtkeychain
     qtscript
     qtwebengine
-  ]
-  ++ pimExternalApplications.kmailApplications;
+  ] ++ pimExternalApplications.kmailApplications;
   outputs = [ "out" "doc" ];
   propagatedUserEnvPkgs = [ kdepim-runtime kwallet akonadi ];
   postFixup = ''
