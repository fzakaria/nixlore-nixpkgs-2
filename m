From: "Jeremy Schlatter" <jeremy@jeremyschlatter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] writers: fix typo in comment
Date: Fri, 06 Jan 2023 04:27:09 +0000
Message-ID: <209267.patch.2581bc08daec@nixpkgs.nixlore.dev>
In-Reply-To: <209267@nixpkgs.nixlore.dev>
References: <209267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209267/commits/2581bc08daec711eaf4b36cc1eb82c91fc78ba73
X-GitHub-Login: jeremyschlatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/writers/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/writers/default.nix b/pkgs/build-support/writers/default.nix
index e964ca6b19c0..88da1ca54a97 100644
--- a/pkgs/build-support/writers/default.nix
+++ b/pkgs/build-support/writers/default.nix
@@ -101,7 +101,7 @@ let
     interpreter = "${pkgs.bash}/bin/bash";
   };
 
-  # Like writeScriptBIn but the first line is a shebang to bash
+  # Like writeScriptBin but the first line is a shebang to bash
   writeBashBin = name:
     writeBash "/bin/${name}";
 
