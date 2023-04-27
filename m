From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fail2ban: update bantime options
Date: Thu, 27 Apr 2023 08:28:14 +0000
Message-ID: <226693.rc1178800721@nixpkgs.nixlore.dev>
In-Reply-To: <226693.patch.c70dc0596b73@nixpkgs.nixlore.dev>
References: <226693@nixpkgs.nixlore.dev> <226693.patch.c70dc0596b73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226693#discussion_r1178800721
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -330,15 +338,14 @@ in
> [...]
> -        bantime.increment    = ${boolToString cfg.bantime-increment.enable}
> -        bantime.maxtime      = ${cfg.bantime-increment.maxtime}
> -        bantime.factor       = ${cfg.bantime-increment.factor}
> -        bantime.formula      = ${cfg.bantime-increment.formula}
> -        bantime.multipliers  = ${cfg.bantime-increment.multipliers}
> -        bantime.overalljails = ${boolToString cfg.bantime-increment.overalljails}
> -      ''}
> +      # Bantime options

```suggestion
      # Bantime increment options
```
