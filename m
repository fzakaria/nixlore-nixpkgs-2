From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] yt-dlp: 2026.12.06 -> 2026.12.12
Date: Mon, 14 Dec 2026 02:32:37 +0000
Message-ID: <602157.patch.b38b95dad2b7@nixpkgs.nixlore.dev>
In-Reply-To: <602157@nixpkgs.nixlore.dev>
References: <602157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602157/commits/b38b95dad2b773d1abc97338cbf8672135b9813c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/yt-dlp/yt-dlp/compare/2026.12.06...2026.12.12

Changelog: https://github.com/yt-dlp/yt-dlp/blob/2026.12.12/Changelog.md
(cherry picked from commit 2431d5934eb356805f56e13fe9e0a93232d1c838)
---
 pkgs/by-name/yt/yt-dlp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
index a1a2767a77bf..4d6fda9b9144 100644
--- a/pkgs/by-name/yt/yt-dlp/package.nix
+++ b/pkgs/by-name/yt/yt-dlp/package.nix
@@ -32,14 +32,14 @@ python3Packages.buildPythonApplication rec {
   # The websites yt-dlp deals with are a very moving target. That means that
   # downloads break constantly. Because of that, updates should always be backported
   # to the latest stable release.
-  version = "2026.12.06";
+  version = "2026.12.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "yt-dlp";
     repo = "yt-dlp";
     tag = version;
-    hash = "sha256-JVbE0mhbrygY9w3sKAf7kUawz9flY4UXHF+W1WsZSRw=";
+    hash = "sha256-5cO2Eoym8PiAx0fk77C59Yrlk2+YcVaSwNdH7OT4Vzg=";
   };
 
   postPatch = ''
