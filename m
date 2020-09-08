From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: Cannot run nixos-rebuild switch
Date: Tue, 08 Sep 2020 14:41:28 +0000
Message-ID: <97433.c688923839@nixpkgs.nixlore.dev>
In-Reply-To: <97433@nixpkgs.nixlore.dev>
References: <97433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97433#issuecomment-688923839
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah ok the second patch might still be responsible, the return value from `efi_get_reboot_to_firmware` probably survives until the function exits, as TethysSvensson suggested above..
