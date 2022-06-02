From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: 1.29.2 -> 2.6.0
Date: Thu, 02 Jun 2022 12:28:31 +0000
Message-ID: <175843.c1144805863@nixpkgs.nixlore.dev>
In-Reply-To: <175843@nixpkgs.nixlore.dev>
References: <175843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175843#issuecomment-1144805863
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > I am not super sure about that. docker-compose 1 and 2 are totally different and 2 does not support everything 1 did.

- Version 1 is a python script using docker in the background. It's invoked via `docker-compose`.
- Version 2 is implemented as a docker plugin. It is invoked as a docker sub command `docker compose`.

On arch linux they v1 with v2 but also added a [symlink](https://github.com/archlinux/svntogit-community/blob/packages/docker-compose/trunk/PKGBUILD#L40) so that typing `docker-compse` keeps working.
Not sure if this applies on nixos to.

So far I didn't find any incompatibilities between the two.
