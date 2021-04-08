From: "Philip Munksgaard" <philip@munksgaard.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sway: 1.5.1 -> 1.6.0
Date: Thu, 08 Apr 2021 06:29:02 +0000
Message-ID: <118780.patch.804a790a70f7@nixpkgs.nixlore.dev>
In-Reply-To: <118780@nixpkgs.nixlore.dev>
References: <118780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118780/commits/804a790a70f7379568164ece9cf0ba8f3cde986d
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/sway/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
index 1798c8235d05..6171e6ed5404 100644
--- a/pkgs/applications/window-managers/sway/default.nix
+++ b/pkgs/applications/window-managers/sway/default.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation rec {
   pname = "sway-unwrapped";
-  version = "1.5.1";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "swaywm";
