From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/43] python3Packages.plugnplay: orphan
Date: Wed, 22 Mar 2023 14:44:18 +0000
Message-ID: <222544.patch.a42adbfb6e91@nixpkgs.nixlore.dev>
In-Reply-To: <222544@nixpkgs.nixlore.dev>
References: <222544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222544/commits/a42adbfb6e915f3cfb4f398467431d9e66d7179c
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plugnplay/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/plugnplay/default.nix b/pkgs/development/python-modules/plugnplay/default.nix
index 259fe96028a9..a0eda76e4ddf 100644
--- a/pkgs/development/python-modules/plugnplay/default.nix
+++ b/pkgs/development/python-modules/plugnplay/default.nix
@@ -22,6 +22,6 @@ buildPythonPackage rec {
     description = "A Generic plug-in system for python applications";
     homepage = "https://github.com/daltonmatos/plugnplay";
     license = licenses.gpl2Only;
-    maintainers = teams.determinatesystems.members;
+    maintainers = [ ];
   };
 }
