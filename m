From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datadog-agent: 7.36.0 -> 7.38.2
Date: Fri, 08 Jul 2022 07:40:24 +0000
Message-ID: <180655.patch.4ce86f285e3c@nixpkgs.nixlore.dev>
In-Reply-To: <180655@nixpkgs.nixlore.dev>
References: <180655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180655/commits/4ce86f285e3caca0dda1b76e2ab22dc9a9a4344c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/dd-agent/datadog-agent.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/dd-agent/datadog-agent.nix b/pkgs/tools/networking/dd-agent/datadog-agent.nix
index 0ea3407a4ada..56239a851cde 100644
--- a/pkgs/tools/networking/dd-agent/datadog-agent.nix
+++ b/pkgs/tools/networking/dd-agent/datadog-agent.nix
@@ -21,15 +21,15 @@ let
 
 in buildGoModule rec {
   pname = "datadog-agent";
-  version = "7.36.0";
+  version = "7.38.2";
 
   src = fetchFromGitHub {
     inherit owner repo;
     rev = version;
-    sha256 = "sha256-pkbgYE58T9QzV7nCzvfBoTt6Ue8cCMUBSuCBeDtdkzo=";
+    sha256 = "sha256-70g3txEn4ckHo0IZtZ9H0VnLliAEof25cLm6qlAt/a4=";
   };
 
-  vendorSha256 = "sha256-SxdSoZtRAdl3evCpb+3BHWf/uPYJJKgw0CL9scwNfGA=";
+  vendorSha256 = "sha256-IVSnbinSHE1+FpaxDWVv9yzJC9pwHAPq2d1qOueetHs=";
 
   subPackages = [
     "cmd/agent"
