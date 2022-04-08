From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: Add restricted_nameservers option to configure SplitDNS.
Date: Fri, 08 Apr 2022 11:43:20 +0000
Message-ID: <167513.rc846027558@nixpkgs.nixlore.dev>
In-Reply-To: <167513.patch.83dbc8aa6610@nixpkgs.nixlore.dev>
References: <167513@nixpkgs.nixlore.dev> <167513.patch.83dbc8aa6610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167513#discussion_r846027558
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -371,6 +385,7 @@ in
>  
>        dns_config = {
>          nameservers = mkDefault cfg.dns.nameservers;
> +        restricted_nameservers = mkDefault cfg.dns.restricted_nameservers;

```suggestion
        restricted_nameservers = mkDefault cfg.dns.restrictedNameservers;
```
