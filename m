From: "QJoly" <github@thoughtless.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tfautomv: 0.5.1 -> 0.5.2
Date: Tue, 06 Jun 2023 12:08:16 +0000
Message-ID: <236267.patch.3a9522220fd7@nixpkgs.nixlore.dev>
In-Reply-To: <236267@nixpkgs.nixlore.dev>
References: <236267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236267/commits/3a9522220fd72b66058a1c35d63af5312ec198ed
X-GitHub-Login: qjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change ownership of repo
---
 .../networking/cluster/tfautomv/default.nix            | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/cluster/tfautomv/default.nix b/pkgs/applications/networking/cluster/tfautomv/default.nix
index 94dc0754ff70..1374bfe08f36 100644
--- a/pkgs/applications/networking/cluster/tfautomv/default.nix
+++ b/pkgs/applications/networking/cluster/tfautomv/default.nix
@@ -5,21 +5,21 @@
 
 buildGoModule rec {
   pname = "tfautomv";
-  version = "0.5.1";
+  version = "0.5.2";
 
   src = fetchFromGitHub {
-    owner = "padok-team";
+    owner = "busser";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-shpoi/N/gfzisjj1tvZGSEuorqaoOJMhYOjx+Y8F/Ds=";
+    hash = "sha256-/Pli1gTG/68BtPdvF+BAwxFaeBrjj69h6Mtcbfm7UZ8=";
   };
 
-  vendorHash = "sha256-BjmtUamecTSwT7gHM/6uz1r/P8O0TWzp9Dk43rdmxXU=";
+  vendorHash = "sha256-zAshnSqZT9lx9EWvJsMwi6rqvhUWJ/3uJnk+44TGzlU=";
 
   ldflags = [ "-s" "-w" ];
 
   meta = with lib; {
-    homepage = "https://github.com/padok-team/tfautomv";
+    homepage = "https://github.com/busser/tfautomv";
     description = "When refactoring a Terraform codebase, you often need to write moved blocks. This can be tedious. Let tfautomv do it for you";
     license = licenses.asl20;
     maintainers = with maintainers; [ qjoly ];
