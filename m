From: "Skyler Grey" <skyler3665@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pridefetch: 1.0.0 -> 1.1.0
Date: Wed, 12 Oct 2022 05:16:56 +0000
Message-ID: <195618.patch.656846781c5c@nixpkgs.nixlore.dev>
In-Reply-To: <195618@nixpkgs.nixlore.dev>
References: <195618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195618/commits/656846781c5c8969b06d62cc0870123310e50169
X-GitHub-Login: Minion3665
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pridefetch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/pridefetch/default.nix b/pkgs/tools/misc/pridefetch/default.nix
index 9a93c6770e81..80fd1b0e9bc2 100644
--- a/pkgs/tools/misc/pridefetch/default.nix
+++ b/pkgs/tools/misc/pridefetch/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchFromGitHub, python3, zip }: let
-  version = "1.0.0";
-  sha256 = "sha256-/o4er8bO/3HUFXzP+sC+5DYv9EwmxW05o1RT5fEulEg=";
+  version = "1.1.0";
+  sha256 = "sha256-563xOz63vto19yuaHtReV1dSw6BgNf+CLtS3lrPnaoc=";
 
   pname = "pridefetch";
   src = fetchFromGitHub {
