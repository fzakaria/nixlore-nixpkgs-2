From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnote: init at 0.3.4
Date: Sun, 13 Feb 2022 23:51:45 +0000
Message-ID: <156699.rc805435090@nixpkgs.nixlore.dev>
In-Reply-To: <156699.patch.fe350bee92ae@nixpkgs.nixlore.dev>
References: <156699@nixpkgs.nixlore.dev> <156699.patch.fe350bee92ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156699#discussion_r805435090
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/rnote/default.nix b/pkgs/applications/graphics/rnote/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    owner = "flxzt";
> +    repo = "rnote";
> +    rev = "v${version}";
> +    sha256 = "HyVaAuj70c4O2uUuIjnXCQzugV/k3zlZVoaHMory8Jc=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit src;

```suggestion
    inherit src;
    name = "${pname}-${version}";
```
