From: "Izzy Lancaster" <avrisaac555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] headless-config: renamed from headless (2/2)
Date: Sun, 30 May 2021 01:54:56 +0000
Message-ID: <124925.patch.d2c8ad937a7c@nixpkgs.nixlore.dev>
In-Reply-To: <124925@nixpkgs.nixlore.dev>
References: <124925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124925/commits/d2c8ad937a7cbac6e0090ce4ddc06ab91ea75c5e
X-GitHub-Login: xenia-foxtrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"headless.nix" still exists and has previous functionality
---
 nixos/modules/profiles/headless.nix | 5 +++++
 1 file changed, 5 insertions(+)
 create mode 100644 nixos/modules/profiles/headless.nix

diff --git a/nixos/modules/profiles/headless.nix b/nixos/modules/profiles/headless.nix
new file mode 100644
index 000000000000..0c5000e78a16
--- /dev/null
+++ b/nixos/modules/profiles/headless.nix
@@ -0,0 +1,5 @@
+{ ... }:
+
+{
+  imports = [ ./headless-config.nix ];
+}
