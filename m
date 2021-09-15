From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.orjson: improve formatting
Date: Wed, 15 Sep 2021 06:51:57 +0000
Message-ID: <137969.patch.4e2b70d84fc3@nixpkgs.nixlore.dev>
In-Reply-To: <137969@nixpkgs.nixlore.dev>
References: <137969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137969/commits/4e2b70d84fc341085a572efd50aef5cc2fd4c0e3
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jonathan Ringer <jonringer@users.noreply.github.com>
---
 pkgs/development/python-modules/orjson/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/orjson/default.nix b/pkgs/development/python-modules/orjson/default.nix
index de30c84e6ecd..55fbb2df8e25 100644
--- a/pkgs/development/python-modules/orjson/default.nix
+++ b/pkgs/development/python-modules/orjson/default.nix
@@ -33,7 +33,10 @@ buildPythonPackage rec {
 
   format = "pyproject";
 
-  nativeBuildInputs = with rustPlatform; [ cargoSetupHook maturinBuildHook ];
+  nativeBuildInputs = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
 
   buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];
 
