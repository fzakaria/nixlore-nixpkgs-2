From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg-portals: add portals to systemPackages
Date: Wed, 05 Jan 2022 00:38:07 +0000
Message-ID: <148344.c1005281739@nixpkgs.nixlore.dev>
In-Reply-To: <148344@nixpkgs.nixlore.dev>
References: <148344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148344#issuecomment-1005281739
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say the `pkgs.runCommand` solution seems cleaner than pathsToLink, especially considering how unclear this whole situation is. I'm be okay with merging that. Maybe do it only for the kde portal and only if that is enabled, to further reduce clutter?
