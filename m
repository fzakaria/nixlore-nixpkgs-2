From: "Brad Beck" <bradley.beck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cue: 0.4.2 -> 0.4.3
Date: Thu, 21 Apr 2022 14:47:12 +0000
Message-ID: <169590.patch.450a17fe331c@nixpkgs.nixlore.dev>
In-Reply-To: <169590@nixpkgs.nixlore.dev>
References: <169590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169590/commits/450a17fe331c581dae09875f9e13fe59d1f4d657
X-GitHub-Login: bradbeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cue-lang/cue/releases/tag/v0.4.3
Signed-off-by: Brad Beck <bradley.beck@gmail.com>
---
 maintainers/maintainer-list.nix        | 6 ++++++
 pkgs/development/tools/cue/default.nix | 6 +++---
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8dcfb68d3f7c..be55e2759a34 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1670,6 +1670,12 @@
     github = "bouk";
     githubId = 97820;
   };
+  bradbeck = {
+    email = "bradley.beck@gmail.com";
+    github = "bradbeck";
+    githubId = 425664;
+    name = "Brad Beck";
+  };
   bradediger = {
     email = "brad@bradediger.com";
     github = "bradediger";
diff --git a/pkgs/development/tools/cue/default.nix b/pkgs/development/tools/cue/default.nix
index 21370ab9b5a3..2b971c7c0b35 100644
--- a/pkgs/development/tools/cue/default.nix
+++ b/pkgs/development/tools/cue/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "cue";
-  version = "0.4.2";
+  version = "0.4.3";
 
   src = fetchFromGitHub {
     owner = "cue-lang";
     repo = "cue";
     rev = "v${version}";
-    sha256 = "sha256-6HD3wcBo21Dep4ckx+oDWAC4nuTvCzlp0bwQxZox2b4=";
+    sha256 = "sha256-v9MYrijnbtJpTgRZ4hmkaekisOyujldGewCRNbkVzWw=";
   };
 
-  vendorSha256 = "sha256-tY9iwQW6cB1FgLAmkDNMrvIxR+i4aGYhNs4tepI654o=";
+  vendorSha256 = "sha256-jTfV8DJlr5LxS3HjOEBkVzBvZKiySrmINumXSUIq2mI=";
 
   checkPhase = "go test ./...";
 
