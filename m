From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: switch to fetchFromGitHub
Date: Mon, 03 Jan 2022 00:38:43 +0000
Message-ID: <153282.r842454489@nixpkgs.nixlore.dev>
In-Reply-To: <153282@nixpkgs.nixlore.dev>
References: <153282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153282#pullrequestreview-842454489
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM

```
https://github.com/NixOS/nixpkgs/pull/153282

1 package marked as broken and skipped:
natron

1 package blacklisted:
tests.nixos-functions.nixosTest-test

38 packages built:
atheme audacious axoloti badvpn clearlyU creep efont-unicode envypn-font fmbt gjay gohufont grub2 grub2_efi grub2_pvgrub_image grub2_xen hylafaxplus laminar libfaketime libmowgli libmx nxengine-evo os-prober pysideApiextractor pysideGeneratorrunner python38Packages.pyside python38Packages.pysideShiboken python38Packages.pysideTools python39Packages.pyside python39Packages.pysideShiboken python39Packages.pysideTools siji tests.trivial-builders.references tewi-font ucs-fonts uni-vga unifont woeusb woeusb-ng
```


Curious if we should target staging, just to save nixos infrastructure some compute and storage though. End users shouldn't notice these changes

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
