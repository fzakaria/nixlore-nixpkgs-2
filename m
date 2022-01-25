From: "Andreas Schmid" <service@aaschmid.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] colima: 0.3.1 -> 0.3.2
Date: Tue, 25 Jan 2022 21:10:01 +0000
Message-ID: <156768.patch.cec80985702b@nixpkgs.nixlore.dev>
In-Reply-To: <156768@nixpkgs.nixlore.dev>
References: <156768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156768/commits/cec80985702b967d82e4bd22363c64892a80f37a
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Andreas Schmid <service@aaschmid.de>
(cherry picked from commit d8062c345d08c7c3545bf11141faad5eeb2caf66)
---
 pkgs/applications/virtualization/colima/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
index 557941677f9b..4845b1b6466a 100644
--- a/pkgs/applications/virtualization/colima/default.nix
+++ b/pkgs/applications/virtualization/colima/default.nix
@@ -8,13 +8,13 @@
 
 buildGoModule rec {
   pname = "colima";
-  version = "0.3.1";
+  version = "0.3.2";
 
   src = fetchFromGitHub {
     owner = "abiosoft";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-+P4kxiib1xkS4iGC2HrYAt0YMyXyEYPqoo1BkDs7jp8=";
+    sha256 = "sha256-hZ5BqNHQAMzL69ptpbTT+fN4NdV4AFhboCL2t1sF5AQ=";
   };
 
   nativeBuildInputs = [ installShellFiles makeWrapper ];
