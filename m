From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't launch pgadmin4 on master
Date: Wed, 25 May 2022 10:20:42 +0000
Message-ID: <169322.c1137063759@nixpkgs.nixlore.dev>
In-Reply-To: <169322@nixpkgs.nixlore.dev>
References: <169322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169322#issuecomment-1137063759
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `/var/lib/postgresql/13` path has basically nothing to do with `pgadmin4`, but with `postgresql`.

The directory `/var/lib/pgadmin` and `/var/log/pgadmin` need to exist first and permission need to be set to the user running `pgadmin4`.
I did run `pgadmin4` without the systemd service before and this is what worked for me.

Setting another directory for Pgadmin is described in their docs.
