From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.sjcl: init at 0.2.1
Date: Fri, 22 Apr 2022 18:52:27 +0000
Message-ID: <167951.rc856491738@nixpkgs.nixlore.dev>
In-Reply-To: <167951.patch.9a437e6b753e@nixpkgs.nixlore.dev>
References: <167951@nixpkgs.nixlore.dev> <167951.patch.9a437e6b753e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167951#discussion_r856491738
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sjcl/default.nix b/pkgs/development/python-modules/sjcl/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, pycrypto
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sjcl";
> +  version = "0.2.1";
> +
> +  format = "pyproject";

```suggestion
  format = "setuptools";
```

I can't find a `pyproject.toml` file in the repo or sdist.
