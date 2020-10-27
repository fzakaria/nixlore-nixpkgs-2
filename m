From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ngt: 1.8.4 -> 1.12.3-alpha
Date: Tue, 27 Oct 2020 13:24:57 +0000
Message-ID: <101790.rc512687745@nixpkgs.nixlore.dev>
In-Reply-To: <101790.patch.4c2ad5254b85@nixpkgs.nixlore.dev>
References: <101790@nixpkgs.nixlore.dev> <101790.patch.4c2ad5254b85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101790#discussion_r512687745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ngt/default.nix b/pkgs/development/libraries/ngt/default.nix
> @@ -1,20 +1,24 @@
> [...]
>      owner = "yahoojapan";
>      repo = "NGT";
> -    rev = version;
> -    sha256 = "f2019e7916b81f8aeabc57d682904c8447776bf9ba94525d20265b329aa43eb5";
> +    rev = "29c88ff6cd5824d3196986d1f50b834565b6c9dd";
> +    sha256 = "sha256-nu0MJNpaenOB4+evoSVLKmPIuZXVj1Rm9x53+TfhezY=";
>    };
> +  buildInputs = [ openmpi ];

```suggestion
  };

  buildInputs = [ llvmPackages.openmp ];
```
