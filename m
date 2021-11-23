From: "MoritzBoehme" <mr.x@moritzboeh.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] synology-drive: added alias error message which points to synology-drive-client
Date: Tue, 23 Nov 2021 07:50:31 +0000
Message-ID: <147099.patch.b5080c691411@nixpkgs.nixlore.dev>
In-Reply-To: <147099@nixpkgs.nixlore.dev>
References: <147099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147099/commits/b5080c691411e66dadd75286d97f26e72dd835c4
X-GitHub-Login: jcouyang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

synology-drive-client: clear fmt and update error message
---
 pkgs/top-level/aliases.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9767edf86b51..a0f0efda747b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -901,6 +901,7 @@ mapAliases ({
   swfdec = throw "swfdec has been removed as broken and unmaintained."; # added 2020-08-23
   swtpm-tpm2 = swtpm; # added 2021-02-26
   syncthing-cli = syncthing; # added 2021-04-06
+  synology-drive = throw "synology-drive has been superseded by synology-drive-client"; # added 2021-11-26
   system_config_printer = system-config-printer;  # added 2016-01-03
   systemd-cryptsetup-generator = throw "systemd-cryptsetup-generator is now included in the systemd package"; # added 2020-07-12
   systemd_with_lvm2 = throw "systemd_with_lvm2 is obsolete, enabled by default via the lvm module"; # added 2020-07-12
