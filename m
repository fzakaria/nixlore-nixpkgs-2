From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce `types.optionType` and use it for `freeformType`
Date: Thu, 17 Feb 2022 20:33:18 +0000
Message-ID: <149689.rc809445018@nixpkgs.nixlore.dev>
In-Reply-To: <149689.rc767170009@nixpkgs.nixlore.dev>
References: <149689@nixpkgs.nixlore.dev> <149689.rc767170009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149689#discussion_r809445018
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/freeform-submodules.nix b/lib/tests/modules/freeform-submodules.nix
> @@ -0,0 +1,22 @@
> [...]
> +        }))
> +      ];
> +    };
> +  };
> +
> +  config.free.xxx.foo = 10;
> +  config.free.yyy.bar = 10;
> +}

Added some tests now, independent of `freeformType`
