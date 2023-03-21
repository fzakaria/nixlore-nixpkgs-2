From: "Lily Foster" <lily@lily.flowers>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_teams-for-linux:_1.0.53_=E2=86=92_1.0.59?=
Date: Tue, 21 Mar 2023 23:42:27 +0000
Message-ID: <222440.patch.2a2dfe539aa7@nixpkgs.nixlore.dev>
In-Reply-To: <222440@nixpkgs.nixlore.dev>
References: <222440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222440/commits/2a2dfe539aa719cfd488710952dc3fed437c9db6
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/teams-for-linux/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix b/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix
index 16887e900c0f..2ea2de235bb2 100644
--- a/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix
+++ b/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation rec {
   pname = "teams-for-linux";
-  version = "1.0.53";
+  version = "1.0.59";
 
   src = fetchFromGitHub {
     owner = "IsmaelMartinez";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-zigcOshtRQuQxJBXPWVmTjj5+4AorR5WW8lHVInUKFg=";
+    sha256 = "sha256-82uRZEktKHMQhozG5Zpa2DFu1VZOEDBWpsbfgMzoXY8=";
   };
 
   offlineCache = fetchYarnDeps {
