From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] kodi: expose internal ffmpeg derivation
Date: Wed, 24 Mar 2021 01:17:45 +0000
Message-ID: <117430.patch.932e9807fefb@nixpkgs.nixlore.dev>
In-Reply-To: <117430@nixpkgs.nixlore.dev>
References: <117430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117430/commits/932e9807fefba25ade0bc57cab7405aaa1ff1e99
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kodi/unwrapped.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index 1b665418f3f9..6f926176eaf8 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -230,6 +230,7 @@ in stdenv.mkDerivation {
 
     passthru = {
       pythonPackages = python3Packages;
+      ffmpeg = ffmpeg;
     };
 
     meta = with lib; {
