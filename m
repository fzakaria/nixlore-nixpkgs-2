From: "arcnmx" <git@git.arcn.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-studio: set meta.mainProgram
Date: Fri, 07 Apr 2023 16:50:33 +0000
Message-ID: <225183.patch.bcdbabdbde34@nixpkgs.nixlore.dev>
In-Reply-To: <225183@nixpkgs.nixlore.dev>
References: <225183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225183/commits/bcdbabdbde34e92edc463430a039ea8644d5579d
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index 3d96ebd8deab..418745ffb466 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -227,6 +227,7 @@ in runCommand
         canary = [ alapshin ];
         dev = canary;
       }."${channel}";
+      mainProgram = pname;
     };
   }
   ''
