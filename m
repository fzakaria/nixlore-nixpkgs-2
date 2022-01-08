From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Slim down iso_gnome output size
Date: Sat, 08 Jan 2022 23:14:26 +0000
Message-ID: <154064.c1008176668@nixpkgs.nixlore.dev>
In-Reply-To: <154064@nixpkgs.nixlore.dev>
References: <154064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154064#issuecomment-1008176668
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The exact accounting for Hydra's limit should be on NAR size, e.g. `nix path-info -s ./result`

... though headroom will be nice anyway, so `du` should be close enough.
