From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trinsic-cli: init at 1.1.0
Date: Thu, 18 Nov 2021 17:36:50 +0000
Message-ID: <146458.rc752475656@nixpkgs.nixlore.dev>
In-Reply-To: <146458.patch.d87cb1d3c8e4@nixpkgs.nixlore.dev>
References: <146458@nixpkgs.nixlore.dev> <146458.patch.d87cb1d3c8e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146458#discussion_r752475656
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/trinsic-cli/default.nix b/pkgs/tools/admin/trinsic-cli/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    url = "https://github.com/trinsic-id/sdk/releases/download/v${version}/trinsic-cli-vendor-${version}.tar.gz";
> +    sha256 = "7e5377e8460ebb1253b9974e02d0077ffc58f2b4712cf7896f1bef7e9f580cd4";
> +  };
> +
> +  cargoVendorDir = "vendor";
> +  doCheck = false;
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [ darwin.Security ];

```suggestion
  buildInputs = lib.optionals stdenv.isDarwin [ Security ];
```
