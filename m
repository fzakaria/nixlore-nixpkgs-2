From: "Lassulus" <github@lassul.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
Date: Tue, 14 Jul 2020 21:39:33 +0000
Message-ID: <93154.patch.2679946c858f@nixpkgs.nixlore.dev>
In-Reply-To: <93154@nixpkgs.nixlore.dev>
References: <93154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93154/commits/2679946c858f01e8fa17deb9cf0b278559f42101
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 .../networking/browsers/tor-browser-bundle-bin/default.nix       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
index 8179fbfc0c3b..4b8a1238c010 100644
--- a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
+++ b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
@@ -46,6 +46,7 @@
 
 # Hardening
 , graphene-hardened-malloc
+# crashes with intel driver
 , useHardenedMalloc ? false
 
 # Whether to disable multiprocess support to work around crashing tabs
