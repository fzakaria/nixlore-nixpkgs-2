From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pciutils: fixup musl support
Date: Sun, 23 Aug 2020 05:12:25 +0000
Message-ID: <96012.c678730456@nixpkgs.nixlore.dev>
In-Reply-To: <96012@nixpkgs.nixlore.dev>
References: <96012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96012#issuecomment-678730456
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant that musl can be used "normally" (dynamically) and maybe that's even more common, so I wouldn't generally put the implication there.  The typical approach for static builds in NixPkgs seems to add configurability to the package and set it in `pkgs/top-level/static.nix` (and keep default dynamic).
