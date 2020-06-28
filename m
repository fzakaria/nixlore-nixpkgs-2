From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Python fbprophet
Date: Sun, 28 Jun 2020 04:50:19 +0000
Message-ID: <91701.rc446599965@nixpkgs.nixlore.dev>
In-Reply-To: <91701.patch.d29d5a5643c7@nixpkgs.nixlore.dev>
References: <91701@nixpkgs.nixlore.dev> <91701.patch.d29d5a5643c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91701#discussion_r446599965
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmdstanpy/default.nix b/pkgs/development/python-modules/cmdstanpy/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  propagatedBuildInputs = [ pandas ujson numpy ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/stan-dev/cmdstanpy";
> +    description = "CmdStanPy is a lightweight interface to Stan for Python users which provides the necessary objects and functions to do Bayesian inference given a probability model written as a Stan program and data.";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ CmdStanPy ];

```suggestion
    maintainers = with maintainers; [ CmdStanPy ];
```
```
undefined variable 'CmdStanPy' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/packet-spot-eval-3/pkgs/development/python-modules/cmdstanpy/default.nix:18:39
```
Please add yourself to maintainers.nix, with this following commit message
```
maintainers: add <name>
```
