From: "arcnmx" <git@git.arcn.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvme-cli: meta.mainProgram
Date: Tue, 21 Mar 2023 17:14:19 +0000
Message-ID: <222386.patch.c448edd408c9@nixpkgs.nixlore.dev>
In-Reply-To: <222386@nixpkgs.nixlore.dev>
References: <222386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222386/commits/c448edd408c94759cd0131d24fc1439254adc319
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvme-cli/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/nvme-cli/default.nix b/pkgs/os-specific/linux/nvme-cli/default.nix
index f645b5bd5de4..307cc51a0bd8 100644
--- a/pkgs/os-specific/linux/nvme-cli/default.nix
+++ b/pkgs/os-specific/linux/nvme-cli/default.nix
@@ -48,5 +48,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
     maintainers = with maintainers; [ mic92 ];
+    mainProgram = "nvme";
   };
 }
