From: "AngryAnt" <AngryAnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] espanso: 0.7.3 -> 2.1.8
Date: Thu, 11 May 2023 06:29:04 +0000
Message-ID: <231062.c1543410440@nixpkgs.nixlore.dev>
In-Reply-To: <231062@nixpkgs.nixlore.dev>
References: <231062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231062#issuecomment-1543410440
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should there be an `espanso-wayland` that overrides `waylandSupport = true`? I wasn't able to find conventions for Wayland support in nixpkgs.

Going with `espanso-wayland` offering the override would follow an existing trend - whether or not it is convention:
https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=-wayland
This list used to also include `firefox-wayland` for example.
