From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine, winetricks: add updateScript
Date: Wed, 29 Mar 2023 17:55:16 +0000
Message-ID: <201917.c1489052207@nixpkgs.nixlore.dev>
In-Reply-To: <201917@nixpkgs.nixlore.dev>
References: <201917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201917#issuecomment-1489052207
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been wondering that myself for a few months; the nixpkgs-update logs indicate that there haven't been any unstable Wine builds since January, but this is far from the only package whose logs are that old. The scripts that generate the list of packages to try do include the right attribute paths; there's some roulette involved thanks to https://github.com/nix-community/infra/pull/341 but this does seem quite unlucky.

There's some serious jank at the core of the nixpkgs-update infra and I have been off-and-on mulling over ways to improve it for a little while, ideally adding some more transparency into issues like this. No promises on when I submit something though.
