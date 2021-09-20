From: "Ayush Karnawat" <ayush.karnawat97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/development/tools/profiling/pprof/default.nix
Date: Mon, 20 Sep 2021 16:37:34 +0000
Message-ID: <138721.patch.b4b93ca76885@nixpkgs.nixlore.dev>
In-Reply-To: <138721@nixpkgs.nixlore.dev>
References: <138721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138721/commits/b4b93ca76885475e0a43b38735d8b359be5345cb
X-GitHub-Login: karnawhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/profiling/pprof/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/profiling/pprof/default.nix b/pkgs/development/tools/profiling/pprof/default.nix
index ef090932fc9b..bffb42409ce9 100644
--- a/pkgs/development/tools/profiling/pprof/default.nix
+++ b/pkgs/development/tools/profiling/pprof/default.nix
@@ -5,7 +5,7 @@
 
 buildGoModule rec {
   pname = "pprof-unstable";
-  version = "2021-09-30";
+  version = "unstable-2021-09-30";
 
   src = fetchFromGitHub {
     owner = "google";
