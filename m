From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-option: add backwards compatibility layer
Date: Sat, 10 Jul 2021 10:29:09 +0000
Message-ID: <129835.patch.5cc8b96efe69@nixpkgs.nixlore.dev>
In-Reply-To: <129835@nixpkgs.nixlore.dev>
References: <129835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129835/commits/5cc8b96efe694ae687234cabc355f5491307b5bc
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a basic `nixos-option/default.nix` file to provide some
measure of backwards compatibility with Nixpkgs prior to
ce6f17f9530ea013d267e07d2dd958bb4e3019dd.
---
 nixos/modules/installer/tools/nixos-option/default.nix | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 nixos/modules/installer/tools/nixos-option/default.nix

diff --git a/nixos/modules/installer/tools/nixos-option/default.nix b/nixos/modules/installer/tools/nixos-option/default.nix
new file mode 100644
index 000000000000..061460f38a3b
--- /dev/null
+++ b/nixos/modules/installer/tools/nixos-option/default.nix
@@ -0,0 +1 @@
+{ pkgs, ... }: pkgs.nixos-option
