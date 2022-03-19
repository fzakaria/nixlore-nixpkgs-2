From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] CODEOWNERS: add members of NixOS/systemd as well
Date: Sat, 19 Mar 2022 11:46:10 +0000
Message-ID: <164850.patch.73e92f61bf5c@nixpkgs.nixlore.dev>
In-Reply-To: <164850@nixpkgs.nixlore.dev>
References: <164850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164850/commits/73e92f61bf5cc4ddc01e79680b4dc802eea548e8
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 28116af65bf3..4f5839c8b5f5 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -78,10 +78,10 @@
 /nixos/lib/test-driver  @tfc
 
 # Systemd
-/nixos/modules/boot/systemd.nix      @NixOS/systemd
-/nixos/modules/boot/systemd-*.nix    @NixOS/systemd
-/nixos/lib/systemd-*.nix             @NixOS/systemd
-/pkgs/os-specific/linux/systemd      @NixOS/systemd
+/nixos/modules/boot/systemd.nix      @NixOS/systemd @flokli @arianvp @NinjaTrappeur @aanderse
+/nixos/modules/boot/systemd-*.nix    @NixOS/systemd @flokli @arianvp @NinjaTrappeur @aanderse
+/nixos/lib/systemd-*.nix             @NixOS/systemd @flokli @arianvp @NinjaTrappeur @aanderse
+/pkgs/os-specific/linux/systemd      @NixOS/systemd @flokli @arianvp @NinjaTrappeur @aanderse
 
 # Updaters
 ## update.nix
