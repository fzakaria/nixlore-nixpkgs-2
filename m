From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Add maxConcurrentRenewals option
Date: Mon, 07 Aug 2023 21:28:59 +0000
Message-ID: <246665.rc1286399022@nixpkgs.nixlore.dev>
In-Reply-To: <246665.patch.c8142a964edc@nixpkgs.nixlore.dev>
References: <246665@nixpkgs.nixlore.dev> <246665.patch.c8142a964edc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246665#discussion_r1286399022
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -721,6 +749,19 @@ in {
> [...]
>        };
>  
> +      maxConcurrentRenewals = mkOption {
> +        type = types.int;
> +        default = 5;
> +        description = lib.mdDoc ''
> +          The maximum number of certificate renewals to run in parallel.
> +          This is achieved by chaining the services together with Systemd unit

```suggestion
          This is achieved by chaining the services together with systemd unit
```

see [Spelling](https://www.freedesktop.org/wiki/Software/systemd/) ;)
