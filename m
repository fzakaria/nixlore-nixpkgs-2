From: "Alejandro Angulo" <iam@alejandr0angul0.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rl-2311: mention upgrade of html-proofer to major version 5
Date: Sun, 13 Aug 2023 22:21:14 +0000
Message-ID: <248984.patch.501314109d9a@nixpkgs.nixlore.dev>
In-Reply-To: <248984@nixpkgs.nixlore.dev>
References: <248984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248984/commits/501314109d9a33e5df756c6c0f661823207ee982
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2311.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index f6e80cf4957a..d0a1c10b0bf5 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -140,6 +140,8 @@
 
 - Emacs macport version 29 was introduced.
 
+- The `html-proofer` package has been updated from major version 3 to major version 5, which includes [breaking changes](https://github.com/gjtorikian/html-proofer/blob/v5.0.8/UPGRADING.md).
+
 ## Other Notable Changes {#sec-release-23.11-notable-changes}
 
 - The Cinnamon module now enables XDG desktop integration by default. If you are experiencing collisions related to xdg-desktop-portal-gtk you can safely remove `xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];` from your NixOS configuration.
