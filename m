From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: disallow relative paths
Date: Sat, 05 Nov 2022 18:07:56 +0000
Message-ID: <199077.c1304603065@nixpkgs.nixlore.dev>
In-Reply-To: <199077@nixpkgs.nixlore.dev>
References: <199077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199077#issuecomment-1304603065
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am now against changing the working directory (I think absolute and `~`-relative paths are enough) so let's at least postpone it.

For this PR, a couple suggestions left:
- add a TODO comment mentioning our intentions for the next release
- clarify in the description that only absolute and `~`-relative paths are allowed, with `~` referring to `cfg.user`'s home directory

@ofborg test syncthing syncthing-init
