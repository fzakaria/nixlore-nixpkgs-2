From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyopenssl: 19.1.0 -> 20.0.0
Date: Sun, 13 Dec 2020 10:00:20 +0000
Message-ID: <105454.c743981890@nixpkgs.nixlore.dev>
In-Reply-To: <105454@nixpkgs.nixlore.dev>
References: <105454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105454#issuecomment-743981890
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, this is the i686 version of the package failing, x86_64 is OK
>
> Can I test this locally without rebuilding the world? I tried `nix-build '<nixpkgs>' --arg crossSystem '(import <nixpkgs> {}).lib.systems.examples.gnu32' -A python3Packages.pyopenssl` but it looks like it's now building gcc :)

Does it work with `pkgs.pkgsi686Linux`?
