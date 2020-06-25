From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diskonaut: init at 0.3.0
Date: Thu, 25 Jun 2020 13:35:04 +0000
Message-ID: <91460.rc445562234@nixpkgs.nixlore.dev>
In-Reply-To: <91460.patch.2dad77e05c5e@nixpkgs.nixlore.dev>
References: <91460@nixpkgs.nixlore.dev> <91460.patch.2dad77e05c5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91460#discussion_r445562234
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/diskonaut/default.nix b/pkgs/tools/misc/diskonaut/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "diskonaut";
> +    rev = "f716f629c0a2c5e9c20e5e81c6ba260b357c9ed3";
> +    sha256 = "0r2f3rljq82c8vzmg9anwxiz3bbsn1n4g9vmnda4hg9kxg96v26a";
> +  };
> +
> +  buildInputs = [ ];
> +
> +  cargoSha256 = "1gvl78pkjbiy68k4j1g42195skkf3m00pfyhimrac4imrap7nvsw";

```suggestion
  cargoSha256 = "03hqdg6pnfxnhwk0xwhwmbrk4dicjpjllbbai56a3391xac5wmi6";
```

Remove empty `buildInputs`, this Cargo SHA-256 corresponds to version 0.3.0.
