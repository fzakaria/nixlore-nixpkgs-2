From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Sun, 02 Jul 2023 13:11:06 +0000
Message-ID: <240982.c1616656753@nixpkgs.nixlore.dev>
In-Reply-To: <240982@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#issuecomment-1616656753
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius Am I missing something? [SIIT-DC](https://nicmx.github.io/Jool/en/siit-dc.html) can already be done: it's just something like
> 
> ```
> services.jool.enable = true;
> services.jool.siit = {
>   enable = true;
>   config.globals.pool6 = "2001:db8:46::/96";
>   config.eamt = [ { "ipv6 prefix": "2001:db8:12:34::1/128", "ipv4 prefix": "192.0.2.1/32" } ];
> };
> ```

I'm not sure how this achieve multi-tenancy.
