From: "Ayush Karnawat" <ayush.karnawat97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Apply suggestions from code review
Date: Mon, 20 Sep 2021 16:37:35 +0000
Message-ID: <138721.patch.2acc86a2f1e3@nixpkgs.nixlore.dev>
In-Reply-To: <138721@nixpkgs.nixlore.dev>
References: <138721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138721/commits/2acc86a2f1e370424737f469d63f5d0441ba3974
X-GitHub-Login: karnawhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/profiling/pprof/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/profiling/pprof/default.nix b/pkgs/development/tools/profiling/pprof/default.nix
index bffb42409ce9..03460f7f04c0 100644
--- a/pkgs/development/tools/profiling/pprof/default.nix
+++ b/pkgs/development/tools/profiling/pprof/default.nix
@@ -4,13 +4,13 @@
 }:
 
 buildGoModule rec {
-  pname = "pprof-unstable";
+  pname = "pprof";
   version = "unstable-2021-09-30";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "pprof";
-    inherit rev;
+    rev = "7fe48b4c820be13151ae35ce5a5e3f54f1b53eef";
     sha256 = "05nr3igdigs1586qplwfm17hfw0v81jy745g6vayq7cbplljfjb1";
   };
 
