From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: set extraDomainNames for acme
Date: Sun, 02 Jul 2023 07:03:32 +0000
Message-ID: <239982.c1616415317@nixpkgs.nixlore.dev>
In-Reply-To: <239982@nixpkgs.nixlore.dev>
References: <239982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239982#issuecomment-1616415317
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the info of caddy event handler, which did not exist last time I checked[1].

Using https://github.com/mholt/caddy-events-exec and giving the `caddy` user permissions to reload the needed service seems doable.

[1]: https://github.com/caddyserver/dist/pull/84
