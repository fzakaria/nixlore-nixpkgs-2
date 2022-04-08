From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: Add restricted_nameservers option to configure SplitDNS.
Date: Fri, 08 Apr 2022 11:42:42 +0000
Message-ID: <167513.rc846027132@nixpkgs.nixlore.dev>
In-Reply-To: <167513.patch.83dbc8aa6610@nixpkgs.nixlore.dev>
References: <167513@nixpkgs.nixlore.dev> <167513.patch.83dbc8aa6610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167513#discussion_r846027132
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -204,6 +204,20 @@ in
>            '';
>          };
>  
> +        restricted_nameservers = mkOption {
> +          type = with types; attrsOf (listOf str);
> +          default = {};
> +          description = ''
> +            [Split DNS](see https://tailscale.com/kb/1054/dns/), list of search domains and the DNS to query for each one.

```suggestion
            A list of search domains and the DNS to query for each one.
            See <link xlink:href="https://tailscale.com/kb/1054/dns">Split DNS</link>.
```
