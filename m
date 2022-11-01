From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update nixos/lib/systemd-unit-options.nix
Date: Tue, 01 Nov 2022 16:28:08 +0000
Message-ID: <199007.patch.8ba82cc62233@nixpkgs.nixlore.dev>
In-Reply-To: <199007@nixpkgs.nixlore.dev>
References: <199007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199007/commits/8ba82cc62233582e41a488e6cb84985bc821e39f
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Naïm Favier <n@monade.li>
---
 nixos/lib/systemd-unit-options.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
index f25917150986..44f26572a23b 100644
--- a/nixos/lib/systemd-unit-options.nix
+++ b/nixos/lib/systemd-unit-options.nix
@@ -81,7 +81,7 @@ in rec {
         Units that want (i.e. depend on) this unit. The default method for
         starting a unit by default at boot time is to set this option to
         '["multi-user.target"]' for system services. Likewise for user units
-        (`systemd.user.<name>.*`) set it to `["default.target" ]` to make a unit
+        (`systemd.user.<name>.*`) set it to `["default.target"]` to make a unit
         start by default when the user `<name>` logs on.
 
         This option creates a `.wants` symlink in the given target that exists
