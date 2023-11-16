From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python3Packages.glueviz: init at 1.14.1
Date: Thu, 16 Nov 2023 12:12:30 +0000
Message-ID: <208665.rc1395603271@nixpkgs.nixlore.dev>
In-Reply-To: <208665.patch.decee1777984@nixpkgs.nixlore.dev>
References: <208665@nixpkgs.nixlore.dev> <208665.patch.decee1777984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208665#discussion_r1395603271
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpl-scatter-density/default.nix b/pkgs/development/python-modules/mpl-scatter-density/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    "test_default_dpi"
> +  ];
> +
> +  pythonImportsCheck = [ "mpl_scatter_density" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/astrofrog/mpl-scatter-density";
> +    description = "Fast scatter density plots for Matplotlib ";

```suggestion
    description = "Fast scatter density plots for Matplotlib";
```
