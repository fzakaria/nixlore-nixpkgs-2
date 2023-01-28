From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hledger-utils: init at 1.12.1 (also init so far unpackaged dependencies)
Date: Sat, 28 Jan 2023 21:07:06 +0000
Message-ID: <212407.rc1089813226@nixpkgs.nixlore.dev>
In-Reply-To: <212407.patch.ac3d289481a3@nixpkgs.nixlore.dev>
References: <212407@nixpkgs.nixlore.dev> <212407.patch.ac3d289481a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212407#discussion_r1089813226
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/drawilleplot/default.nix b/pkgs/development/python-modules/drawilleplot/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  version = "0.1.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-ZEDroo7KkI2VxdESb2QDX+dPY4UahuuK9L0EddrxJjQ=";
> +  };
> +
> +  propagatedBuildInputs = [drawille matplotlib];

```suggestion
  propagatedBuildInputs = [
    drawille
    matplotlib
  ];
```

Expand lists to one item per line.
