From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: Simplify screen sharing
Date: Tue, 20 Jul 2021 10:12:33 +0000
Message-ID: <123034.c883273455@nixpkgs.nixlore.dev>
In-Reply-To: <123034@nixpkgs.nixlore.dev>
References: <123034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123034#issuecomment-883273455
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS module for Sway doesn't start a service for `xdg-desktop-portal` by default `(this option only has an effect with xdg.portal.enable)`.

> both home-manager and nixos-rebuild fail to build the config.

Not sure what's happening here. AFAIK HM should be completely isolated from the NixOS config.
This probably requires further analysis and should also be a dedicated GH issue if it's really something that requires a change in Nixpkgs instead of the HM repo (might make sense to discuss it there first?).
