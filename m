From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify-tui: add collection variant patch
Date: Mon, 02 May 2022 16:49:24 +0000
Message-ID: <170915.c1115114504@nixpkgs.nixlore.dev>
In-Reply-To: <170915@nixpkgs.nixlore.dev>
References: <170915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170915#issuecomment-1115114504
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> works now using nixpkgs-review pr 170915. I guess cargoPatches is only for the lock file?

Yeah I thougt about that as well, but apparently they are just joined together if I read the [source ](https://github.com/NixOS/nixpkgs/blob/fa86dc70893ccc3836b6ac90c70bcde59647724b/pkgs/build-support/rust/build-rust-package/default.nix#L134) correctly. But hey if it works `¯\_(ツ)_/¯`
> Anyways, I can't seem to reproduce the upstream issue of the inability to play liked song, they play fine for me. But I guess it depends on your spotify account?

For me, it only occurred when I previously played my liked songs on my mobile phone or via the web client, and never through spotify-tui.
> If this patch fixes things for you then LGTM, it's better if upstream would move to a newer rspotify version though... But for now this will do.

And I agree that an upstream update would be best, but as far as I understood rspotify had a lot of breaking changes, so it would take a considerable effort.
