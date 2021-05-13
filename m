From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/all-hardware: add sdcard support
Date: Thu, 13 May 2021 21:47:14 +0000
Message-ID: <122902.c840854074@nixpkgs.nixlore.dev>
In-Reply-To: <122902@nixpkgs.nixlore.dev>
References: <122902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122902#issuecomment-840854074
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that adding sdhci modules won't necessarily make it possible to boot from the SD card. The initial boot firmware from the computer (e.g. your UEFI, the "BIOS") needs to be able to. If it was able to get to stage-1, but failed to mount, then that will fix it.
