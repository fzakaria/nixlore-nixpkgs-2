From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot update touches EFI variables when told not to
Date: Mon, 31 Jan 2022 18:17:23 +0000
Message-ID: <151336.c1026070235@nixpkgs.nixlore.dev>
In-Reply-To: <151336@nixpkgs.nixlore.dev>
References: <151336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151336#issuecomment-1026070235
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similar issue which I fixed by running "sudo nixos-rebuild --install-bootloader switch"
