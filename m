From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/all-hardware: add sdcard support
Date: Thu, 13 May 2021 21:33:53 +0000
Message-ID: <122902.patch.4199e4f36275@nixpkgs.nixlore.dev>
In-Reply-To: <122902@nixpkgs.nixlore.dev>
References: <122902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122902/commits/4199e4f36275ba7cb54dfa56f6ad84297f8bdeef
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/all-hardware.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/profiles/all-hardware.nix b/nixos/modules/profiles/all-hardware.nix
index c7a13974a516..2afaac4bde55 100644
--- a/nixos/modules/profiles/all-hardware.nix
+++ b/nixos/modules/profiles/all-hardware.nix
@@ -33,6 +33,9 @@ in
       # SCSI support (incomplete).
       "3w-9xxx" "3w-xxxx" "aic79xx" "aic7xxx" "arcmsr"
 
+      # SD card support (incomplete)
+      "sdhci"
+
       # USB support, especially for booting from USB CD-ROM
       # drives.
       "uas"
