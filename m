From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Mon, 29 Jul 2024 08:19:56 +0000
Message-ID: <225051.rc1694795807@nixpkgs.nixlore.dev>
In-Reply-To: <225051.rc1694565264@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev> <225051.rc1694565264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#discussion_r1694795807
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -62,6 +62,82 @@ The following is an example expression using `buildGoModule`:
> [...]
> +        inherit (previousAttrs.src) owner repo;
> +        rev = "v${finalAttrs.version}";
> +        hash = "sha256-gVTpzmXekQxGMucDKskGi+e+34nJwwsXwvQTjRO6Gdg=";
> +      };
> +
> +      vendorHash = "sha256-dUvp7FEW09V0xMuhewPGw3TuAic/sD7xyXEYviZ2Ivs=";
> +    }
> +  );

> Is this how nixfmt formats it?

Yep. Not sure why it becomes so vertical.
