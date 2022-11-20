From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: CAP_NET_BIND_SERVICE for privileged ports
Date: Sun, 20 Nov 2022 12:08:06 +0000
Message-ID: <195524.c1321115477@nixpkgs.nixlore.dev>
In-Reply-To: <195524@nixpkgs.nixlore.dev>
References: <195524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195524#issuecomment-1321115477
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Answer: the capability is included in the [upstream unit file](https://github.com/caddyserver/dist/blob/master/init/caddy.service#L33), which is included in `systemd.packages` (see https://github.com/NixOS/nixpkgs/pull/147305). @Sohalt is this an issue for you? Which version of Caddy are you using?
