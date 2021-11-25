From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] indicator-sound-switcher: etc
Date: Thu, 25 Nov 2021 20:45:41 +0000
Message-ID: <147413.patch.cf39ec118d9e@nixpkgs.nixlore.dev>
In-Reply-To: <147413@nixpkgs.nixlore.dev>
References: <147413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147413/commits/cf39ec118d9e089bcec4e18ae46fd18adc3f7457
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Formatting

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/audio/indicator-sound-switcher/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/indicator-sound-switcher/default.nix b/pkgs/applications/audio/indicator-sound-switcher/default.nix
index 25d6bb0ae7de..9f6bdb76bff5 100644
--- a/pkgs/applications/audio/indicator-sound-switcher/default.nix
+++ b/pkgs/applications/audio/indicator-sound-switcher/default.nix
@@ -16,6 +16,7 @@
 python3Packages.buildPythonApplication rec {
   pname = "indicator-sound-switcher";
   version = "2.3.6";
+
   src = fetchFromGitHub {
     owner = "yktoo";
     repo = pname;
