From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanomq: 0.16.3 -> 0.18.2
Date: Sat, 20 May 2023 16:57:06 +0000
Message-ID: <232475.rc1199635013@nixpkgs.nixlore.dev>
In-Reply-To: <232475.rc1199631672@nixpkgs.nixlore.dev>
References: <232475@nixpkgs.nixlore.dev> <232475.rc1199631672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232475#discussion_r1199635013
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mqtt/nanomq/default.nix b/pkgs/servers/mqtt/nanomq/default.nix
> @@ -1,25 +1,65 @@
> [...]
>      rev = finalAttrs.version;
> -    hash = "sha256-9w4afVxuJbYrkagpAe1diftDnjrRjunyhJdJ0BZq3K0=";
> +    hash = "sha256-ld+UuuIWcAIt4XkC+wTbgwNUoIyyyjWi+U90YL3I3Tw=";
>      fetchSubmodules = true;
>    };
>  
> +  patches = [
> +    # https://github.com/emqx/nanomq/pull/1250

Ah - I completely forgot to update this after that was merged.

Standby...
