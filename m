From: "Avi Zurel" <avi@kensodev.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Upgrade to the latest version of Node18
Date: Wed, 22 Mar 2023 19:52:22 +0000
Message-ID: <222603.patch.7d0ff88109a2@nixpkgs.nixlore.dev>
In-Reply-To: <222603@nixpkgs.nixlore.dev>
References: <222603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222603/commits/7d0ff88109a2c984dae9e98c0ed38f403985330f
X-GitHub-Login: KensoDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v18.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v18.nix b/pkgs/development/web/nodejs/v18.nix
index 766fabc3c9e1..4ad1d48a6665 100644
--- a/pkgs/development/web/nodejs/v18.nix
+++ b/pkgs/development/web/nodejs/v18.nix
@@ -9,8 +9,8 @@ let
 in
 buildNodejs {
   inherit enableNpm;
-  version = "18.14.2";
-  sha256 = "sha256-+8Nk3SX+4srMDyAz2y2GEV/AdXUxDqDmRAi4Fw0JxoU=";
+  version = "18.15.0";
+  sha256 = "0dxa9mcda1jpbw721i3yx6141sm0d5j1h8sw362355zz318dci4f";
   patches = [
     ./disable-darwin-v8-system-instrumentation.patch
     ./bypass-darwin-xcrun-node16.patch
