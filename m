From: "Johannes Arnold" <johannes.arnold@stud.uni-hannover.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] octoprint.python.pkgs.displaylayerprogress: 1.23.2 -> 1.23.3
Date: Mon, 28 Sep 2020 14:00:04 +0000
Message-ID: <99010.patch.414a31878f0f@nixpkgs.nixlore.dev>
In-Reply-To: <99010@nixpkgs.nixlore.dev>
References: <99010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99010/commits/414a31878f0f6d2bec9271601cd53eb6d2a23189
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/octoprint/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
index ae16210c770c..d251570fbce3 100644
--- a/pkgs/applications/misc/octoprint/plugins.nix
+++ b/pkgs/applications/misc/octoprint/plugins.nix
@@ -255,13 +255,13 @@ in {
 
   displaylayerprogress = buildPlugin rec {
     pname = "OctoPrint-DisplayLayerProgress";
-    version = "1.23.2";
+    version = "1.23.3";
 
     src = fetchFromGitHub {
       owner = "OllisGit";
       repo = pname;
       rev = version;
-      sha256 = "0yv8gy5dq0rl7zxkvqa98az391aiixl8wbzkyvbmpjar9r6whdzm";
+      sha256 = "1nnh2nlwfia8mcm78qk93x8c0flzsyjbal9088x0ghjyr51174fg";
     };
 
     meta = with stdenv.lib; {
