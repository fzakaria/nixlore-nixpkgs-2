From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldeep: init at 1.0.9
Date: Fri, 01 Jan 2021 19:50:25 +0000
Message-ID: <108120.rc550800521@nixpkgs.nixlore.dev>
In-Reply-To: <108120.patch.13e6f7df36d3@nixpkgs.nixlore.dev>
References: <108120@nixpkgs.nixlore.dev> <108120.patch.13e6f7df36d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108120#discussion_r550800521
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/commandparse/default.nix b/pkgs/development/python-modules/commandparse/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "06mcxc0vs5qdcywalgyx5zm18z4xcsrg5g0wsqqv5qawkrvmvl53";
> +  };
> +
> +  # tests only distributed upstream source, not PyPi
> +  doCheck = false;
> +

```suggestion
  doCheck = false;
```
