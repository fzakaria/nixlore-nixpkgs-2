From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: use the configured nix package for nixos-install
Date: Mon, 05 Oct 2020 18:09:21 +0000
Message-ID: <99615.c703798516@nixpkgs.nixlore.dev>
In-Reply-To: <99615@nixpkgs.nixlore.dev>
References: <99615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99615#issuecomment-703798516
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ma27
> I'm not a RM, but is there anything wrong with shipping another ISO with "experimental stuff" which uses e.g. nixUnstable by default?

> @andir 
> As far as I am concerned add as nixos-install-flaky command that can be enabled via a NixOS option and we enable that in the official install images. I just don't want a second version that'll never be used on my installed systems.

I'd be fine with a `nixos-install-flake` in the installer ISO and an option.
