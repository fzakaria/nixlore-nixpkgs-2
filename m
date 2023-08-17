From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.numpyro: 0.11.0 -> 0.12.1
Date: Thu, 17 Aug 2023 18:00:37 +0000
Message-ID: <246761.rc1297565487@nixpkgs.nixlore.dev>
In-Reply-To: <246761.patch.e2dc22802f4c@nixpkgs.nixlore.dev>
References: <246761@nixpkgs.nixlore.dev> <246761.patch.e2dc22802f4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246761#discussion_r1297565487
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/funsor/default.nix b/pkgs/development/python-modules/funsor/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +      description = "Functional tensors for probabilistic programming";
> +      homepage = "https://funsor.pyro.ai";
> +      changelog = "https://github.com/pyro-ppl/funsor/releases/tag/${version}";
> +      license = licenses.asl20;
> +      maintainers = with maintainers; [ GaetanLepage ];
> +    };
> +  };
> +in self

why is this let-in necessary?
