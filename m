From: "Yt" <happysalada@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/development/python-modules/fairseq/default.nix
Date: Sun, 09 Jul 2023 03:22:26 +0000
Message-ID: <242398.patch.5da0087d8162@nixpkgs.nixlore.dev>
In-Reply-To: <242398@nixpkgs.nixlore.dev>
References: <242398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242398/commits/5da0087d816267d79f4d53d62e4e5dfe27acda7b
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/development/python-modules/fairseq/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/fairseq/default.nix b/pkgs/development/python-modules/fairseq/default.nix
index 65e18fb62b76..92d8a5e78560 100644
--- a/pkgs/development/python-modules/fairseq/default.nix
+++ b/pkgs/development/python-modules/fairseq/default.nix
@@ -34,7 +34,6 @@ in
 buildPythonPackage rec {
   inherit version pname;
 
-  # Pypi source package doesn't contain tests
   src = fetchFromGitHub {
     owner = "pytorch";
     repo = pname;
