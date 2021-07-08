From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bic: init at 1.0.0
Date: Thu, 08 Jul 2021 22:47:05 +0000
Message-ID: <129678.rc666563812@nixpkgs.nixlore.dev>
In-Reply-To: <129678.patch.26f2495d4012@nixpkgs.nixlore.dev>
References: <129678@nixpkgs.nixlore.dev> <129678.patch.26f2495d4012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129678#discussion_r666563812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bic/default.nix b/pkgs/development/interpreters/bic/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "1.0.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/hexagonal-sun/${pname}/releases/download/v${version}/${pname}-v${version}.tar.gz";
> +    sha256 = "553324e39d87df59930d093a264c14176d5e3aaa24cd8bff276531fb94775100";
> +  };
> +
> +  buildInputs = [ readline gmp flex bison];

```suggestion
  nativeBuildInputs = [ flex bison ];

  buildInputs = [ readline gmp ];
```
