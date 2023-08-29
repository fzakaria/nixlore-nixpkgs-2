From: "Sergei Lukianov" <me@slukjanov.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sanoid: 2.1.0 -> 2.2.0
Date: Tue, 29 Aug 2023 09:26:43 +0000
Message-ID: <252104.patch.8d0ea82a49f0@nixpkgs.nixlore.dev>
In-Reply-To: <252104@nixpkgs.nixlore.dev>
References: <252104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252104/commits/8d0ea82a49f023da4c400f47e7562552c4a1469c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2+ years w/o releases, there are few very nice features added like
snapshots holding and remote deletion

(cherry picked from commit f354d6d950f2f3c216f254c0f244eedf4ee0fc53)
---
 pkgs/tools/backup/sanoid/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/backup/sanoid/default.nix b/pkgs/tools/backup/sanoid/default.nix
index d2b37615e903d..a215a9f3180fd 100644
--- a/pkgs/tools/backup/sanoid/default.nix
+++ b/pkgs/tools/backup/sanoid/default.nix
@@ -3,13 +3,13 @@
 
 stdenv.mkDerivation rec {
   pname = "sanoid";
-  version = "2.1.0";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "jimsalterjrs";
     repo = pname;
     rev = "v${version}";
-    sha256 = "12g5cjx34ys6ix6ivahsbr3bbbi1fmjwdfdk382z6q71w3pyxxzf";
+    sha256 = "sha256-qfRGZ10fhLL4tJL97VHrdOkO/4OVpa087AsL9t8LMmk=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
