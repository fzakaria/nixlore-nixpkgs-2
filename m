From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.azure-*: update
Date: Sat, 04 Feb 2023 21:34:17 +0000
Message-ID: <211553.rc1096588865@nixpkgs.nixlore.dev>
In-Reply-To: <211553@nixpkgs.nixlore.dev>
References: <211553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211553#discussion_r1096588865
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-cosmos/default.nix b/pkgs/development/python-modules/azure-cosmos/default.nix
> @@ -6,12 +6,12 @@
> [...]
> -  version = "3.2.0";
> +  version = "4.3.0";
>    pname = "azure-cosmos";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "4f77cc558fecffac04377ba758ac4e23f076dc1c54e2cf2515f85bc15cbde5c6";
> +    sha256 = "";

```suggestion
    sha256 = "";
```

?

Try: `e2d993af0ce7598fbfee2c3c9776dcd47b75a47f3ccbe43bb372a601cd3d5f20`
