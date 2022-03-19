From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] CODEOWNERS: use correct paths for systemd
Date: Sat, 19 Mar 2022 11:46:12 +0000
Message-ID: <164850.patch.d220f223ec66@nixpkgs.nixlore.dev>
In-Reply-To: <164850@nixpkgs.nixlore.dev>
References: <164850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164850/commits/d220f223ec66f8eb71a1e96c6c859e3918a67ee1
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: zowoq <59103226+zowoq@users.noreply.github.com>
---
 .github/CODEOWNERS | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 895652830ee6..cb9e7bfb04c1 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -78,8 +78,8 @@
 /nixos/lib/test-driver  @tfc
 
 # Systemd
-/nixos/modules/boot/systemd.nix      @NixOS/systemd @Kloenk
-/nixos/modules/boot/systemd-*.nix    @NixOS/systemd @Kloenk
+/nixos/modules/system/boot/systemd.nix      @NixOS/systemd @Kloenk
+/nixos/modules/system/boot/systemd    @NixOS/systemd @Kloenk
 /nixos/lib/systemd-*.nix             @NixOS/systemd @Kloenk
 /pkgs/os-specific/linux/systemd      @NixOS/systemd @Kloenk
 
