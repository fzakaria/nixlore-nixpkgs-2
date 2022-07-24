From: "meowmeowcat" <meowmeowcat1211@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update default.nix
Date: Sun, 24 Jul 2022 11:30:35 +0000
Message-ID: <182688.patch.89d19fc7d1c7@nixpkgs.nixlore.dev>
In-Reply-To: <182688@nixpkgs.nixlore.dev>
References: <182688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182688/commits/89d19fc7d1c7a880679997bdfc030f9686d1f45f
X-GitHub-Login: dukecat0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pipx/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pipx/default.nix b/pkgs/development/python-modules/pipx/default.nix
index 8e80afbafc33..27ccfd3aef48 100644
--- a/pkgs/development/python-modules/pipx/default.nix
+++ b/pkgs/development/python-modules/pipx/default.nix
@@ -7,6 +7,7 @@
 , packaging
 , importlib-metadata
 , pytestCheckHook
+, hatchling
 }:
 
 buildPythonPackage rec {
@@ -28,6 +29,7 @@ buildPythonPackage rec {
     userpath
     argcomplete
     packaging
+    hatchling
   ] ++ lib.optionals (pythonOlder "3.8") [
     importlib-metadata
   ];
