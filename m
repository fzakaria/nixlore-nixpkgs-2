From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.virtualboxGuestAdditions: xserverABI
Date: Mon, 18 Apr 2022 08:34:53 +0000
Message-ID: <169177.c1101219877@nixpkgs.nixlore.dev>
In-Reply-To: <169177@nixpkgs.nixlore.dev>
References: <169177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169177#issuecomment-1101219877
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for the problematic job, with this PR I can `nix build -f nixos/release.nix ova.x86_64-linux` after working around some nixos module/docs issue by:
```diff
--- a/nixos/modules/installer/virtualbox-demo.nix
+++ b/nixos/modules/installer/virtualbox-demo.nix
@@ -25,0 +26,2 @@
+  documentation.enable = false;
+
```
