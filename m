From: "Nate Faber" <nathaniel@njfaber.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Lint code
Date: Sun, 04 Oct 2020 08:56:48 +0000
Message-ID: <99538.patch.d823965b188f@nixpkgs.nixlore.dev>
In-Reply-To: <99538@nixpkgs.nixlore.dev>
References: <99538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99538/commits/d823965b188fdc6df165e2060b15e78f42f5e2a9
X-GitHub-Login: vividn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/qtile/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/qtile/default.nix b/pkgs/applications/window-managers/qtile/default.nix
index 047bc9f05993..280ec067658a 100644
--- a/pkgs/applications/window-managers/qtile/default.nix
+++ b/pkgs/applications/window-managers/qtile/default.nix
@@ -45,7 +45,7 @@ python37Packages.buildPythonApplication rec {
     psutil
     pyxdg
     pygobject3
-  ]; 
+  ];
 
   postInstall = ''
     wrapProgram $out/bin/qtile \
