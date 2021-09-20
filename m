From: "Ayush Karnawat" <ayush.karnawat97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/development/tools/profiling/pprof/default.nix
Date: Mon, 20 Sep 2021 16:37:33 +0000
Message-ID: <138721.patch.7d4c4a71bb66@nixpkgs.nixlore.dev>
In-Reply-To: <138721@nixpkgs.nixlore.dev>
References: <138721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138721/commits/7d4c4a71bb665ecdc10c1b7f2a165c088c4bc64b
X-GitHub-Login: karnawhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/profiling/pprof/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/profiling/pprof/default.nix b/pkgs/development/tools/profiling/pprof/default.nix
index 0a92a9c0f9bd..ef090932fc9b 100644
--- a/pkgs/development/tools/profiling/pprof/default.nix
+++ b/pkgs/development/tools/profiling/pprof/default.nix
@@ -6,7 +6,6 @@
 buildGoModule rec {
   pname = "pprof-unstable";
   version = "2021-09-30";
-  rev = "7fe48b4c820be13151ae35ce5a5e3f54f1b53eef";
 
   src = fetchFromGitHub {
     owner = "google";
