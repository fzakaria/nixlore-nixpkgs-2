From: "yoctocell" <public@yoctocell.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitAndTools.gita: 0.10.10 -> 0.11.9
Date: Tue, 12 Jan 2021 17:33:31 +0000
Message-ID: <109130.patch.0714396196a9@nixpkgs.nixlore.dev>
In-Reply-To: <109130@nixpkgs.nixlore.dev>
References: <109130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109130/commits/0714396196a9c8bdc04ee367ca4f00ccd2ca79c7
X-GitHub-Login: yoctocell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/gita/default.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/gita/default.nix b/pkgs/applications/version-management/git-and-tools/gita/default.nix
index 3e07a93458b7..6f20e4a44c6f 100644
--- a/pkgs/applications/version-management/git-and-tools/gita/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/gita/default.nix
@@ -9,12 +9,12 @@
 }:
 
 buildPythonApplication rec {
-  version = "0.10.10";
+  version = "0.11.9";
   pname = "gita";
 
   src = fetchFromGitHub {
-    sha256 = "0k7hicncbrqvhmpq1w3v1309bqij6izw31xs8xcb8is85dvi754h";
-    rev = "v${version}";
+    sha256 = "9+zuLAx9lMfltsBqjvsivJ5wPnStPfq11XgGMv/JDpY=";
+    rev = version;
     repo = "gita";
     owner = "nosarthur";
   };
