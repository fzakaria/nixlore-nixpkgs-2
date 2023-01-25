From: "D Anzorge" <d.anzorge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] streamlink: 5.1.2 -> 5.2.1
Date: Wed, 25 Jan 2023 02:06:26 +0000
Message-ID: <212517.patch.8c622b4a415d@nixpkgs.nixlore.dev>
In-Reply-To: <212517@nixpkgs.nixlore.dev>
References: <212517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212517/commits/8c622b4a415da0e7532ea9fb6771cd6e45dd342e
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://github.com/streamlink/streamlink/releases/tag/5.2.0
- https://github.com/streamlink/streamlink/releases/tag/5.2.1
---
 pkgs/applications/video/streamlink/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/streamlink/default.nix b/pkgs/applications/video/streamlink/default.nix
index 6a8207e7bc16..d10fd2e21a79 100644
--- a/pkgs/applications/video/streamlink/default.nix
+++ b/pkgs/applications/video/streamlink/default.nix
@@ -6,12 +6,12 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "streamlink";
-  version = "5.1.2";
+  version = "5.2.1";
   format = "pyproject";
 
   src = python3Packages.fetchPypi {
     inherit pname version;
-    hash = "sha256-UB9gTT2/rQXV1Q7UQywEHlGBCJDMDmXupD8nYII4dno=";
+    hash = "sha256-/YcFH5t9x9EsmK7oPvSECmhL2ypHYgPvsMdL1IupEfw=";
   };
 
   nativeCheckInputs = with python3Packages; [
@@ -35,6 +35,7 @@ python3Packages.buildPythonApplication rec {
     requests
     websocket-client
     urllib3
+    certifi
   ]) ++ [
     ffmpeg
   ];
