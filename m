From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] time-decode: 4.2.0 -> 6.1.0
Date: Tue, 16 May 2023 16:28:33 +0000
Message-ID: <232267.patch.407e142a14c0@nixpkgs.nixlore.dev>
In-Reply-To: <232267@nixpkgs.nixlore.dev>
References: <232267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232267/commits/407e142a14c05b45cf9787ebcb9d118e304970cb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/digitalsleuth/time_decode/compare/refs/tags/v4.2.0...v6.1.0

Changelog: https://github.com/digitalsleuth/time_decode/releases/tag/v6.1.0
---
 pkgs/tools/misc/time-decode/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/time-decode/default.nix b/pkgs/tools/misc/time-decode/default.nix
index 03b2e04dffe8..5d6f3ed8a958 100644
--- a/pkgs/tools/misc/time-decode/default.nix
+++ b/pkgs/tools/misc/time-decode/default.nix
@@ -5,14 +5,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "time-decode";
-  version = "4.2.0";
+  version = "6.1.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "digitalsleuth";
     repo = "time_decode";
     rev = "refs/tags/v${version}";
-    hash = "sha256-6OSa8tOTAzQbi5aYPDJotWApeh8E3wi4V7RN16Go/E4=";
+    hash = "sha256-LbXycu3Yiku9ToW+WS/yUqwicvckj2IkP09TiZkRXnk=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
