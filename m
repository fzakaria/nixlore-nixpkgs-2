From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: add extraSettings option
Date: Wed, 19 Apr 2023 17:16:09 +0000
Message-ID: <227054.rc1171637682@nixpkgs.nixlore.dev>
In-Reply-To: <227054.patch.cc6f4a8fd2f2@nixpkgs.nixlore.dev>
References: <227054@nixpkgs.nixlore.dev> <227054.patch.cc6f4a8fd2f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227054#discussion_r1171637682
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -202,6 +202,20 @@ in
>         '';
>        };
>  
> +      extraSettings = mkOption {
> +        type = with types; attrsOf (oneOf [ bool ints.positive str ]);
> +        default = {};
> +        description = lib.mdDoc ''
> +          Extra default configuration for all jails (i.e.: [DEFAULT]). See

```suggestion
          Extra default configuration for all jails (i.e. `[DEFAULT]`). See
```
