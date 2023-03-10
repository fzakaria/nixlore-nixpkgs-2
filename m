From: "Vincent Haupert" <vincent@yaxi.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-runner: 2.302.1 -> 2.303.0
Date: Fri, 10 Mar 2023 11:48:30 +0000
Message-ID: <220469.patch.38e0330878d4@nixpkgs.nixlore.dev>
In-Reply-To: <220469@nixpkgs.nixlore.dev>
References: <220469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220469/commits/38e0330878d41fe6aa1ed69e358cbcf1bec804c1
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/github-runner/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/github-runner/default.nix b/pkgs/development/tools/continuous-integration/github-runner/default.nix
index e6b22a99bd17..8c4e52b22bb0 100644
--- a/pkgs/development/tools/continuous-integration/github-runner/default.nix
+++ b/pkgs/development/tools/continuous-integration/github-runner/default.nix
@@ -15,13 +15,13 @@
 }:
 buildDotnetModule rec {
   pname = "github-runner";
-  version = "2.302.1";
+  version = "2.303.0";
 
   src = fetchFromGitHub {
     owner = "actions";
     repo = "runner";
     rev = "v${version}";
-    hash = "sha256-hPZzqTJGwcBxajLjU0TuIQ2KLnDl9E66seuutm9JWDo=";
+    hash = "sha256-bzCa3OI8/pE8K9U38RN0xWbLkjJPA4mUlsrbH1etpG4=";
     # Required to obtain HEAD's Git commit hash
     leaveDotGit = true;
   };
