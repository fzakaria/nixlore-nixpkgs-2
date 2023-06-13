From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yara: 4.3.1 -> 4.3.2
Date: Tue, 13 Jun 2023 07:35:45 +0000
Message-ID: <237503.patch.ca00ff25a54c@nixpkgs.nixlore.dev>
In-Reply-To: <237503@nixpkgs.nixlore.dev>
References: <237503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237503/commits/ca00ff25a54c1b78e3872c69a4547f4485783857
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/VirusTotal/yara/compare/v4.3.1...v4.3.2
---
 pkgs/tools/security/yara/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/yara/default.nix b/pkgs/tools/security/yara/default.nix
index dc6d4acb6cbe..8443378f4aaf 100644
--- a/pkgs/tools/security/yara/default.nix
+++ b/pkgs/tools/security/yara/default.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "yara";
-  version = "4.3.1";
+  version = "4.3.2";
 
   src = fetchFromGitHub {
     owner = "VirusTotal";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-Q+Q52W/MhurG3x0CIr0nv31qc4bdaLDk9AGGpMxKOcI=";
+    hash = "sha256-TmMHn/Zi/ZyJGHobEg9r1uLWu7e+8XJPwCvnUhQlD6I=";
   };
 
   nativeBuildInputs = [
