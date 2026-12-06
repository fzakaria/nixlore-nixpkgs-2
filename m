From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] yt-dlp: 2026.11.23 -> 2026.12.06
Date: Sun, 06 Dec 2026 06:41:52 +0000
Message-ID: <598223.patch.70c149b75ba0@nixpkgs.nixlore.dev>
In-Reply-To: <598223@nixpkgs.nixlore.dev>
References: <598223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598223/commits/70c149b75ba03cae6c5199b9e3f15d605acc98d9
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206064152.WdBvztO3QHET_o07yDZio54WBpPKvQ2qxJvsARiAKEY@z>

Changelog: https://github.com/yt-dlp/yt-dlp/releases/tag/2026.12.06
Diff: https://github.com/yt-dlp/yt-dlp/compare/2026.11.23...2026.12.06
---
 pkgs/by-name/yt/yt-dlp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
index d5b552b71a01..a1a2767a77bf 100644
--- a/pkgs/by-name/yt/yt-dlp/package.nix
+++ b/pkgs/by-name/yt/yt-dlp/package.nix
@@ -32,14 +32,14 @@ python3Packages.buildPythonApplication rec {
   # The websites yt-dlp deals with are a very moving target. That means that
   # downloads break constantly. Because of that, updates should always be backported
   # to the latest stable release.
-  version = "2026.11.23";
+  version = "2026.12.06";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "yt-dlp";
     repo = "yt-dlp";
     tag = version;
-    hash = "sha256-BpxnzY9GOs9sTv/ZWAwYiiJS7VfaMtp5HHOtXDAGgc0=";
+    hash = "sha256-JVbE0mhbrygY9w3sKAf7kUawz9flY4UXHF+W1WsZSRw=";
   };
 
   postPatch = ''
