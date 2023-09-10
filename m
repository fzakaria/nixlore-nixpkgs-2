From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxifier: init at 0.13.0
Date: Sun, 10 Sep 2023 04:57:26 +0000
Message-ID: <254328.rc1320692377@nixpkgs.nixlore.dev>
In-Reply-To: <254328.r1618728853@nixpkgs.nixlore.dev>
References: <254328@nixpkgs.nixlore.dev> <254328.r1618728853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254328#discussion_r1320692377
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmuxifier/default.nix b/pkgs/tools/misc/tmuxifier/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jimeh";
> +    repo = "tmuxifier";
> +    rev = "v${version}";
> +    sha256 = "sha256-7TvJnvtZEo5h45PcSy3tJN09UblswV0mQbTaKjgLyqw=";
> +  };
> +
> +  buildInputs = [ gnused ];

```suggestion
```
