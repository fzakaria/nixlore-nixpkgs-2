From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build mesa with `override stdenv llvmPackages_10.lldClang`
Date: Sun, 19 Jul 2020 15:23:55 +0000
Message-ID: <92828.c660662654@nixpkgs.nixlore.dev>
In-Reply-To: <92828@nixpkgs.nixlore.dev>
References: <92828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92828#issuecomment-660662654
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I am in `mesa.meta.maintainers`... but honestly I don't see motivation for me to invest time into making it work with a non-default compiler.  EDIT: to be clear, if someone finds a fix and it won't make the expression too ugly, we can merge it.
