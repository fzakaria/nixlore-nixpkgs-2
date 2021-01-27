From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabula-java: Init at 1.04
Date: Wed, 27 Jan 2021 08:58:13 +0000
Message-ID: <110905.rc565131866@nixpkgs.nixlore.dev>
In-Reply-To: <110905.patch.c6aa16f6159e@nixpkgs.nixlore.dev>
References: <110905@nixpkgs.nixlore.dev> <110905.patch.c6aa16f6159e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110905#discussion_r565131866
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tabula-java/default.nix b/pkgs/applications/misc/tabula-java/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/tabulapdf/tabula-java/releases/download/v${version}/tabula-${version}-jar-with-dependencies.jar";
> +    sha256 = "12d0jcc3j0q8jbqv0gzfiif7c8ig37834vb8yq0jnyr0s72k30xw";
> +  };
> +
> +  buildInputs = [ makeWrapper ];
> +
> +  phases = [ "installPhase" ];

```suggestion
```

Please disable the phases you don't want to run eg dontUnpack = true;
