From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pufferpanel: init
Date: Sun, 16 Apr 2023 12:42:54 +0000
Message-ID: <225274.rc1167896370@nixpkgs.nixlore.dev>
In-Reply-To: <225274.rc1161173406@nixpkgs.nixlore.dev>
References: <225274@nixpkgs.nixlore.dev> <225274.rc1161173406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225274#discussion_r1167896370
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pufferpanel.nix b/nixos/modules/services/misc/pufferpanel.nix
> @@ -0,0 +1,621 @@
> [...]
> +    else
> +      null;
> +
> +  mkOptionNullable = { type, default ? null, ... }@args:
> +    lib.mkOption (args // {
> +      type = lib.types.nullOr type;
> +      inherit default;
> +    });

Removed those functions after https://github.com/NixOS/nixpkgs/pull/225274#discussion_r1161951357 discussion.
