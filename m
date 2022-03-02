From: "simeoncarstens" <simeoncarstens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python39Packages.pymc3: fix
Date: Wed, 02 Mar 2022 17:13:20 +0000
Message-ID: <161947.rc817916269@nixpkgs.nixlore.dev>
In-Reply-To: <161947.patch.dd24ce20a29e@nixpkgs.nixlore.dev>
References: <161947@nixpkgs.nixlore.dev> <161947.patch.dd24ce20a29e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161947#discussion_r817916269
X-GitHub-Login: simeoncarstens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/theano-pymc/default.nix b/pkgs/development/python-modules/theano-pymc/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  meta = {
> +    description = "PyMC theano fork";
> +    homepage = "https://github.com/majidaldo/Theano-PyMC";
> +    license = lib.licenses.asl20;
> +    # maintainers = with lib.maintainers; [ nidabdella ];
> +    # several dependencies are not declared and in the end it requires theano-pymc3
> +    broken = false;

```suggestion
```
