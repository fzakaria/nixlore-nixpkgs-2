From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] nixos/caddy: remove services.caddy.agree
Date: Fri, 20 Nov 2020 23:26:55 +0000
Message-ID: <102186.c731458663@nixpkgs.nixlore.dev>
In-Reply-To: <102186@nixpkgs.nixlore.dev>
References: <102186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102186#issuecomment-731458663
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes an error if `services.caddy.package = pkgs.caddy1`:

```
error: The option `services.caddy.agree' can no longer be used since it's been removed. this option is no longer necessary for Caddy 2
```

At https://github.com/deviant/nixpkgs/blob/6c30370d8dcc081daa744334ab352305525c08fb/nixos/modules/services/web-servers/caddy.nix#L115 the option is used for caddy1.
