From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muzika: unstable-2023-06-07 -> unstable-2023-11-07
Date: Sat, 25 Nov 2023 02:40:43 +0000
Message-ID: <237537.c1826194031@nixpkgs.nixlore.dev>
In-Reply-To: <237537@nixpkgs.nixlore.dev>
References: <237537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237537#issuecomment-1826194031
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `error: error parsing derivation '/nix/store/87r547pjkig1s6sl2q4k1v3kncx4z2rc-nix-prefetch-git.drv': error: expected string 'D', got ''`

Can you check if that .drv file is empty?

You might need to `nix store delete` it or something, but, uh, something might be wrong with your nix store or the backing medium because a malformed .drv file should not happen
