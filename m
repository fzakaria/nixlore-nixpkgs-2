From: "Ben Kelly" <31394095+bezmuth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Correction to version label
Date: Mon, 28 Jun 2021 19:33:41 +0000
Message-ID: <128541.patch.53de65b2a619@nixpkgs.nixlore.dev>
In-Reply-To: <128541@nixpkgs.nixlore.dev>
References: <128541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128541/commits/53de65b2a6199b7840f5dad2aaa8e45fcaeffcd7
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/misc/emulators/citra/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/emulators/citra/default.nix b/pkgs/misc/emulators/citra/default.nix
index 648f9f658d9a..354bb8bc7164 100644
--- a/pkgs/misc/emulators/citra/default.nix
+++ b/pkgs/misc/emulators/citra/default.nix
@@ -2,7 +2,7 @@
 
 mkDerivation {
   pname = "citra";
-  version = "2021-07-01";
+  version = "unstable-2021-07-01";
 
   src = fetchFromGitHub {
     owner = "citra-emu";
