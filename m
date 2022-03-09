From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanctity: init at 1.2.1
Date: Wed, 09 Mar 2022 14:31:46 +0000
Message-ID: <162007.rc822709005@nixpkgs.nixlore.dev>
In-Reply-To: <162007.patch.53e39c44a709@nixpkgs.nixlore.dev>
References: <162007@nixpkgs.nixlore.dev> <162007.patch.53e39c44a709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162007#discussion_r822709005
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sanctity/default.nix b/pkgs/tools/misc/sanctity/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  cargoSha256 = "sha256-IQp/sSVgKY1j6N+UcifEi74dg/PkZJoeqLekeLc/vMU=";
> +
> +  meta = with lib; {
> +    description = "Test the 16 terminal colors in all combinations";
> +    homepage = "https://codeberg.org/papojari/sanctity";
> +    license = licenses.lgpl3;
> +    platforms = platforms.all;

```suggestion
```

This shouldn't be platforms.all since rust doesn't support platforms.all. Just leave it unset to inherit rust's defaults
