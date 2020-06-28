From: "cartesian-theatrics" <cartesian-theatrics@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Python fbprophet
Date: Sun, 28 Jun 2020 19:59:36 +0000
Message-ID: <91701.rc446691533@nixpkgs.nixlore.dev>
In-Reply-To: <91701.rc446603894@nixpkgs.nixlore.dev>
References: <91701@nixpkgs.nixlore.dev> <91701.rc446603894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91701#discussion_r446691533
X-GitHub-Login: cartesian-theatrics
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fbprophet/default.nix b/pkgs/development/python-modules/fbprophet/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  cmdstanpy' = cmdstanpy.overridePythonAttrs (old: rec {
> +    pname = "cmdstanpy";
> +    version = "0.4.0";
> +    src = fetchPypi {
> +      inherit pname version;
> +      sha256 = "07wmv36adp8jxf6zdas8n407dx51q7la486s7s40anvq6q0x412n";
> +    };
> +  });

Just found out the master branch of `fbprophet` is using the latest `cmdstanpy` version, so we'll just have to wait for the next release to make it into pypi.
