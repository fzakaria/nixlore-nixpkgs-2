From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/all-hardware: add sdcard support
Date: Thu, 13 May 2021 21:44:00 +0000
Message-ID: <122902.c840852703@nixpkgs.nixlore.dev>
In-Reply-To: <122902@nixpkgs.nixlore.dev>
References: <122902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122902#issuecomment-840852703
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OH, oh no...

in #110435 @superloach has a known verified fix for it.

It never got merged (I assumed another contributor would end up merging.)

Adding `sdhci_pci` brings in `sdhci`

```
~ ⬤  modinfo sdhci_pci | grep -i depends
depends:        cqhci,sdhci,mmc_core
```
