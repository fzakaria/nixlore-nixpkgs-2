From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslinux: make reproducible
Date: Sat, 27 Jun 2020 17:31:54 +0000
Message-ID: <91672.c650589524@nixpkgs.nixlore.dev>
In-Reply-To: <91672@nixpkgs.nixlore.dev>
References: <91672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91672#issuecomment-650589524
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The reason why I needed to import the patch is that it was missing `memdisk/Makefile` and it tried to use git to determine a date.

Could we pass `HEXDATE=0x00000000` to `makeFlags` instead?
