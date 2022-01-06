From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/security/evil-winrm/default.nix
Date: Thu, 06 Jan 2022 17:41:02 +0000
Message-ID: <153752.patch.72898a0f2bc7@nixpkgs.nixlore.dev>
In-Reply-To: <153752@nixpkgs.nixlore.dev>
References: <153752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153752/commits/72898a0f2bc777838de23993bf537896281219d5
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/evil-winrm/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/security/evil-winrm/default.nix b/pkgs/tools/security/evil-winrm/default.nix
index 641efd5be70e..fe10bfaefec0 100644
--- a/pkgs/tools/security/evil-winrm/default.nix
+++ b/pkgs/tools/security/evil-winrm/default.nix
@@ -4,13 +4,12 @@ stdenv.mkDerivation rec {
   pname = "evil-winrm";
   version = "3.3";
 
-  src = fetchFromGitHub
-    {
-      owner = "Hackplayers";
-      repo = "evil-winrm";
-      rev = "v${version}";
-      sha256 = "sha256-uWhRkq7I/XRWSUpR8lWRhDImE6x0pX9/B3gKhRIhkf8=";
-    };
+  src = fetchFromGitHub {
+    owner = "Hackplayers";
+    repo = "evil-winrm";
+    rev = "v${version}";
+    sha256 = "sha256-uWhRkq7I/XRWSUpR8lWRhDImE6x0pX9/B3gKhRIhkf8=";
+  };
 
   env = bundlerEnv {
     name = pname;
