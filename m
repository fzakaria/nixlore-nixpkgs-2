From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] monado: set mainProgram to monado-cli
Date: Sat, 28 May 2022 19:42:38 +0000
Message-ID: <175185.patch.407fcf8ad98c@nixpkgs.nixlore.dev>
In-Reply-To: <175185@nixpkgs.nixlore.dev>
References: <175185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175185/commits/407fcf8ad98c4e64cbde76ae2d283a717daf119c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e428b1bca3b467d60ea88016b3783a276932c1a9)
---
 pkgs/applications/graphics/monado/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/graphics/monado/default.nix b/pkgs/applications/graphics/monado/default.nix
index 66cc4f9ed262..41a2487a8525 100644
--- a/pkgs/applications/graphics/monado/default.nix
+++ b/pkgs/applications/graphics/monado/default.nix
@@ -120,5 +120,6 @@ stdenv.mkDerivation rec {
     license = licenses.boost;
     maintainers = with maintainers; [ expipiplus1 prusnak ];
     platforms = platforms.linux;
+    mainProgram = "monado-cli";
   };
 }
