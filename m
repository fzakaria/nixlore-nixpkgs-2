From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Help wanted: implicit declaration of function
Date: Fri, 26 Jun 2020 14:22:49 +0000
Message-ID: <91609.c650206235@nixpkgs.nixlore.dev>
In-Reply-To: <91609@nixpkgs.nixlore.dev>
References: <91609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91609#issuecomment-650206235
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://logs.nix.samueldr.com/nixos-dev/2020-06-16#3608905
>
> It looks like libelf is no longer sufficient for new versions of the kernel; 5.8 introduces https://github.com/torvalds/linux/commit/28fe1d7bf89f8ed5be70b98a33932dbaf99345dd which needs `gelf_getsymshndx`, but that only exists with elfutils, not libelf.
