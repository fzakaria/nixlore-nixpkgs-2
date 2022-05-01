From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why is GRUB enabled by default?
Date: Sun, 01 May 2022 13:39:54 +0000
Message-ID: <171133.c1114241553@nixpkgs.nixlore.dev>
In-Reply-To: <171133@nixpkgs.nixlore.dev>
References: <171133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171133#issuecomment-1114241553
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Double false = true;
Unless I'm misunderstanding, ``boot.isContainer`` is still false at ``nixos-rebuild`` or ``nixos-install``, assuming you don't enable it manually, thus ``default = !config.boot.isContainer;`` becomes true. Thus, GRUB is technically enabled by default.
