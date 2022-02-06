From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swaylock not getting through pam check, when installed through home-manager
Date: Sun, 06 Feb 2022 19:14:33 +0000
Message-ID: <158025.c1030895502@nixpkgs.nixlore.dev>
In-Reply-To: <158025@nixpkgs.nixlore.dev>
References: <158025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158025#issuecomment-1030895502
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I may have narrowed it down, though not 100% sure.

I can lock (and unlock) with Swaylock installed from NixOS (`/nix/store/3dhs4kbd15z4ngxnacrx99kfcywnjgc1-swaylock-1.5/bin/swaylock`).
But I cannot do so with [Swaylock effects](https://search.nixos.org/packages?channel=21.11&show=swaylock-effects&from=0&size=50&sort=relevance&type=packages&query=swaylock-effects) installed via home-manager.

I've tried both by just executing their `/nix/store` binaries manually.

Does anyone here (besides @gnxlxnxx who hasn't responded yet) use Swaylock effects?
How could one make a test for this, like the [one you mentioned](https://github.com/NixOS/nixpkgs/pull/158027) @primeos?
