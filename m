From: "Izzy Lancaster" <avrisaac555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] amazon-config: renamed from amazon-image (2/2)
Date: Sun, 30 May 2021 01:54:59 +0000
Message-ID: <124925.patch.f6a88e035fcc@nixpkgs.nixlore.dev>
In-Reply-To: <124925@nixpkgs.nixlore.dev>
References: <124925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124925/commits/f6a88e035fcc52366c7b9cb2113a5f7053544cd4
X-GitHub-Login: xenia-foxtrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"amazon-image.nix" still exists and has previous functionality
---
 nixos/modules/virtualisation/amazon-image.nix | 8 ++++++++
 1 file changed, 8 insertions(+)
 create mode 100644 nixos/modules/virtualisation/amazon-image.nix

diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
new file mode 100644
index 000000000000..2935e0cb3b4f
--- /dev/null
+++ b/nixos/modules/virtualisation/amazon-image.nix
@@ -0,0 +1,8 @@
+# Import "amazon-config.nix" and enable it.
+# This supports existing "configuration.nix" files that reference this file.
+
+{ ... }:
+
+{
+  imports = [ ./amazon-config.nix ];
+}
