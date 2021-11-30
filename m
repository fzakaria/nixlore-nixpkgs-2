From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Tue, 30 Nov 2021 18:18:13 +0000
Message-ID: <147557.c982896658@nixpkgs.nixlore.dev>
In-Reply-To: <147557@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#issuecomment-982896658
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering if I should make this slightly more complex, and make all Cr* projects add a `--run ${pkgs.cr-support/prepCr.sh}` script that adds a bash array of chrome flags and then `--flags "${crFlags[@]}"` instead of the current one-liner.

It would allow more complex rules but OTOH it's more magic.
