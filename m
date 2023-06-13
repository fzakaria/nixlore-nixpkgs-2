From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Tue, 13 Jun 2023 12:04:45 +0000
Message-ID: <234615.rc1228015374@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1227359058@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1227359058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1228015374
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/gvariant.nix b/lib/gvariant.nix
> @@ -0,0 +1,181 @@
> [...]
> +
> +  mkValue = v:
> +    if builtins.isBool v then
> +      mkBoolean v
> +    else if builtins.isInt v then
> +      mkInt32 v
> +    else if builtins.isFloat v then
> +      mkDouble v

I removed this. What's the GSettings module?
