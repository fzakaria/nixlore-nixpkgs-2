From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] CODEOWNERS: remove @Kloenk from systemd files
Date: Sat, 19 Mar 2022 11:46:13 +0000
Message-ID: <164850.patch.54041b9b84f8@nixpkgs.nixlore.dev>
In-Reply-To: <164850@nixpkgs.nixlore.dev>
References: <164850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164850/commits/54041b9b84f8e43e612f172efe63eff0ab355009
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index cb9e7bfb04c1..78d8385c2da8 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -78,10 +78,10 @@
 /nixos/lib/test-driver  @tfc
 
 # Systemd
-/nixos/modules/system/boot/systemd.nix      @NixOS/systemd @Kloenk
-/nixos/modules/system/boot/systemd    @NixOS/systemd @Kloenk
-/nixos/lib/systemd-*.nix             @NixOS/systemd @Kloenk
-/pkgs/os-specific/linux/systemd      @NixOS/systemd @Kloenk
+/nixos/modules/system/boot/systemd.nix      @NixOS/systemd
+/nixos/modules/system/boot/systemd    @NixOS/systemd
+/nixos/lib/systemd-*.nix             @NixOS/systemd
+/pkgs/os-specific/linux/systemd      @NixOS/systemd
 
 # Updaters
 ## update.nix
