From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] CODEOWNERS: add @NixOS/systemd for systemd files
Date: Sat, 19 Mar 2022 11:46:09 +0000
Message-ID: <164850.patch.72faca439d72@nixpkgs.nixlore.dev>
In-Reply-To: <164850@nixpkgs.nixlore.dev>
References: <164850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164850/commits/72faca439d72f654808a0f6b49ffe3c059a7b55b
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index c4662b044aa7..28116af65bf3 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -77,6 +77,12 @@
 # NixOS integration test driver
 /nixos/lib/test-driver  @tfc
 
+# Systemd
+/nixos/modules/boot/systemd.nix      @NixOS/systemd
+/nixos/modules/boot/systemd-*.nix    @NixOS/systemd
+/nixos/lib/systemd-*.nix             @NixOS/systemd
+/pkgs/os-specific/linux/systemd      @NixOS/systemd
+
 # Updaters
 ## update.nix
 /maintainers/scripts/update.nix   @jtojnar
