From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datalad: 0.16.5 -> 0.17.6
Date: Wed, 15 Jun 2022 01:49:53 +0000
Message-ID: <177702.patch.ae9b0d687391@nixpkgs.nixlore.dev>
In-Reply-To: <177702@nixpkgs.nixlore.dev>
References: <177702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177702/commits/ae9b0d687391e611b8364531528bae438964d332
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/datalad/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/datalad/default.nix b/pkgs/applications/version-management/datalad/default.nix
index 65561aded31f..1ce3f5a37162 100644
--- a/pkgs/applications/version-management/datalad/default.nix
+++ b/pkgs/applications/version-management/datalad/default.nix
@@ -2,13 +2,13 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "datalad";
-  version = "0.16.5";
+  version = "0.17.6";
 
   src = fetchFromGitHub {
     owner = "datalad";
     repo = pname;
-    rev = version;
-    hash = "sha256-6uWOKsYeNZJ64WqoGHL7AsoK4iZd24TQOJ1ECw+K28Y=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-JIY54Qm9M8A3TpPSHtWP8cTbJlsVlM+d07ddyzq72Qw=";
   };
 
   nativeBuildInputs = [ installShellFiles git ];
