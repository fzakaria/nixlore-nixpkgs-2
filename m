From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] helm: enable parallel builds
Date: Thu, 09 Sep 2021 01:17:36 +0000
Message-ID: <137146.patch.ae58f87446d5@nixpkgs.nixlore.dev>
In-Reply-To: <137146@nixpkgs.nixlore.dev>
References: <137146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137146/commits/ae58f87446d572b3efc72ef702de838d7c4cfc39
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/helm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/helm/default.nix b/pkgs/applications/audio/helm/default.nix
index a630bcd18923..db1bb5750f5c 100644
--- a/pkgs/applications/audio/helm/default.nix
+++ b/pkgs/applications/audio/helm/default.nix
@@ -30,6 +30,7 @@
   ];
 
   CXXFLAGS = "-DHAVE_LROUND";
+  enableParallelBuilding = true;
 
   patches = [
     # gcc9 compatibility https://github.com/mtytel/helm/pull/233
