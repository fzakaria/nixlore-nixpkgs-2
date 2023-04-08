From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/programs/dconf: redesign profiles
Date: Sat, 08 Apr 2023 23:59:35 +0000
Message-ID: <189099.rc1161171932@nixpkgs.nixlore.dev>
In-Reply-To: <189099.rc1160227620@nixpkgs.nixlore.dev>
References: <189099@nixpkgs.nixlore.dev> <189099.rc1160227620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189099#discussion_r1161171932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/dconf.nix b/lib/dconf.nix
> @@ -0,0 +1,15 @@
> [...]
> +  };
> +
> +  mkTuple = _elements: {
> +    inherit _elements;
> +
> +    _type = types.tuple;
> +  };
> +}

If that is the full one, we should keep it separate. Maybe add a comment, that it isn't complete and maybe with a ref to hm.
