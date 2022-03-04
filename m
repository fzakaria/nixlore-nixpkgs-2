From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python39Packages.pymc3: fix
Date: Fri, 04 Mar 2022 11:21:46 +0000
Message-ID: <161947.rc819487666@nixpkgs.nixlore.dev>
In-Reply-To: <161947.patch.dd24ce20a29e@nixpkgs.nixlore.dev>
References: <161947@nixpkgs.nixlore.dev> <161947.patch.dd24ce20a29e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161947#discussion_r819487666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/theano-pymc/default.nix b/pkgs/development/python-modules/theano-pymc/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pythonImportsCheck = [ "theano" ];
> +
> +  meta = {
> +    description = "PyMC theano fork";
> +    homepage = "https://github.com/majidaldo/Theano-PyMC";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ nidabdella ];
> +    # several dependencies are not declared and in the end it requires theano-pymc3

```suggestion
```
