From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] CODEOWNERS: only include NixOS/systemd and Kloenk
Date: Sat, 19 Mar 2022 11:46:11 +0000
Message-ID: <164850.patch.42784b3d2002@nixpkgs.nixlore.dev>
In-Reply-To: <164850@nixpkgs.nixlore.dev>
References: <164850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164850/commits/42784b3d20026475933bca01e0cd0f5b6e6c25b8
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 4f5839c8b5f5..895652830ee6 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -78,10 +78,10 @@
 /nixos/lib/test-driver  @tfc
 
 # Systemd
-/nixos/modules/boot/systemd.nix      @NixOS/systemd @flokli @arianvp @NinjaTrappeur @aanderse
-/nixos/modules/boot/systemd-*.nix    @NixOS/systemd @flokli @arianvp @NinjaTrappeur @aanderse
-/nixos/lib/systemd-*.nix             @NixOS/systemd @flokli @arianvp @NinjaTrappeur @aanderse
-/pkgs/os-specific/linux/systemd      @NixOS/systemd @flokli @arianvp @NinjaTrappeur @aanderse
+/nixos/modules/boot/systemd.nix      @NixOS/systemd @Kloenk
+/nixos/modules/boot/systemd-*.nix    @NixOS/systemd @Kloenk
+/nixos/lib/systemd-*.nix             @NixOS/systemd @Kloenk
+/pkgs/os-specific/linux/systemd      @NixOS/systemd @Kloenk
 
 # Updaters
 ## update.nix
