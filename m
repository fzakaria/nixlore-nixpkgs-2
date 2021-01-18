From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] nixos/nomad: use non store path for test
Date: Mon, 18 Jan 2021 13:42:42 +0000
Message-ID: <109761.patch.528fb0020399@nixpkgs.nixlore.dev>
In-Reply-To: <109761@nixpkgs.nixlore.dev>
References: <109761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109761/commits/528fb0020399a9b1fa2e12274352aac5ee461a52
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 nixos/tests/nomad.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/nomad.nix b/nixos/tests/nomad.nix
index 849cade21802..f23d65580840 100644
--- a/nixos/tests/nomad.nix
+++ b/nixos/tests/nomad.nix
@@ -28,7 +28,7 @@ import ./make-test-python.nix (
             };
           };
 
-          extraSettingsPaths = [ config.environment.etc."nomad.custom.json".source ];
+          extraSettingsPaths = [ "/etc/nomad.custom.json" ];
           enableDocker = false;
         };
       };
