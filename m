From: "meowmeowcat" <meowmeowcat1211@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update default.nix
Date: Sun, 24 Jul 2022 11:30:36 +0000
Message-ID: <182688.patch.3935bbd1fc37@nixpkgs.nixlore.dev>
In-Reply-To: <182688@nixpkgs.nixlore.dev>
References: <182688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182688/commits/3935bbd1fc37894c6743598efada98417f818e19
X-GitHub-Login: dukecat0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pipx/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pipx/default.nix b/pkgs/development/python-modules/pipx/default.nix
index 27ccfd3aef48..7651c0c8cf31 100644
--- a/pkgs/development/python-modules/pipx/default.nix
+++ b/pkgs/development/python-modules/pipx/default.nix
@@ -64,6 +64,7 @@ buildPythonPackage rec {
     "legacy_venv"
     "determination"
     "json"
+    "short"
   ];
 
   meta = with lib; {
