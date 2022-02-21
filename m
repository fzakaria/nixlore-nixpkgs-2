From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: bumps (security release)
Date: Mon, 21 Feb 2022 07:26:42 +0000
Message-ID: <161038.c1046550432@nixpkgs.nixlore.dev>
In-Reply-To: <161038@nixpkgs.nixlore.dev>
References: <161038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161038#issuecomment-1046550432
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `qcachegrind` failures has been around in nix for as long as I can remember, it's also not a project maintained by the php community (as far as I know). Last update of it seemed to be 2014: https://sourceforge.net/projects/qcachegrindwin/ wow.

Maybe we should drop that package? Fails to build and isn't updated. This isn't a software graveyard.

The `opcache` extension however is an upstream extension (had to check this, I thought it was a pecl, but that changed in 5.5.0, shows my age I guess). So for that one it could be worth to investigate and maybe report if we find something of value.
