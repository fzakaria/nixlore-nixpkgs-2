From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/programs/dconf: redesign profiles
Date: Thu, 06 Apr 2023 20:26:18 +0000
Message-ID: <189099.rc1160227620@nixpkgs.nixlore.dev>
In-Reply-To: <189099.patch.0967cce18586@nixpkgs.nixlore.dev>
References: <189099@nixpkgs.nixlore.dev> <189099.patch.0967cce18586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189099#discussion_r1160227620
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

Do we even need this here? Why not put it into the module.
