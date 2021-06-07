From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: add `interfaceName` option
Date: Mon, 07 Jun 2021 10:11:19 +0000
Message-ID: <125731.c855798652@nixpkgs.nixlore.dev>
In-Reply-To: <125731@nixpkgs.nixlore.dev>
References: <125731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125731#issuecomment-855798652
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I'm curious what the motivation is to rename it.

Not rename it, just make it able to pass it in from a variable, so I don’t have to reference a magical string from the rest of my configurations that might change. e.g. I have some firewall rules in my nix config that reference the tailscale interface, and it’s just not correct if I can’t pass the name from the nix config.

Besides that, I might want to have multiple tailscale networks running in the future, which would require multiple interfaces.
