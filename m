From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: wire up new memtest efi binary into bootloaders
Date: Fri, 13 Jan 2023 03:39:55 +0000
Message-ID: <199663.c1381276792@nixpkgs.nixlore.dev>
In-Reply-To: <199663@nixpkgs.nixlore.dev>
References: <199663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199663#issuecomment-1381276792
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related, I think -- my memtest boot menu entry fails to find memtest.efi in my @boot subvolume. If I enter grub and edit the path to `@boot/memtest.efi` it works.
