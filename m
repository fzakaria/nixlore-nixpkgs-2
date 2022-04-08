From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radarr fails to handle Gzip encoded requests
Date: Fri, 08 Apr 2022 13:49:50 +0000
Message-ID: <167506.c1092880578@nixpkgs.nixlore.dev>
In-Reply-To: <167506@nixpkgs.nixlore.dev>
References: <167506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167506#issuecomment-1092880578
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I just dropped this in my configuration:
> systemd.services.prowlarr.environment.LD_LIBRARY_PATH="${lib.getLib pkgs.zlib}/lib"

Good enough until we have a fix in nixos.
