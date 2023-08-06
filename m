From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] docker: add main-program
Date: Sun, 06 Aug 2023 20:50:55 +0000
Message-ID: <247576.patch.4f0d455a9002@nixpkgs.nixlore.dev>
In-Reply-To: <247576@nixpkgs.nixlore.dev>
References: <247576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247576/commits/4f0d455a9002b4b9ae2400df09b7ea7971c27a0b
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/docker/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 5deb6d77c37b..4b8fc566bff0 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -274,6 +274,7 @@ rec {
       '';
       license = licenses.asl20;
       maintainers = with maintainers; [ offline vdemeester periklis maxeaubrey ];
+      mainProgram = "docker";
     };
   });
 
