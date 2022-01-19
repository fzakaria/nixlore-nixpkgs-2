From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] systemd v250
Date: Wed, 19 Jan 2022 15:06:56 +0000
Message-ID: <150491.c1016559434@nixpkgs.nixlore.dev>
In-Reply-To: <150491@nixpkgs.nixlore.dev>
References: <150491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150491#issuecomment-1016559434
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> About 3 months / 6 more staging-next cycles until this will be disallowed from being merged until after 22.05 branch-off

Sorry for the nit, but that's a bit of a strong word for a volunteer effort.

I'd have appreciated if this was simply a "We should try to get this in well before the stabilization phase". Also, this should probably not only apply to systemd, but all more scary world-rebuilds with possible fallouts, such as glibc/binutils/coreutils upgrades etc… IMHO, a 3 months blocking/freeze phase is probably a bit too much for a project with a 6 months release cycle.

I'm not the author of this PR, but I'm well aware @andir is doing a lot of thorough testing, even runs his own Hydra jobset (on his own Hydra instance).
