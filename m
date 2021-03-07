From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Sun, 07 Mar 2021 02:38:38 +0000
Message-ID: <114449.rc588961691@nixpkgs.nixlore.dev>
In-Reply-To: <114449.patch.fcd5b991a0bd@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev> <114449.patch.fcd5b991a0bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#discussion_r588961691
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/glow-lang.nix b/pkgs/development/compilers/gerbil/glow-lang.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pre-src = {
> +    fun = fetchFromGitLab;
> +    owner = "mukn";
> +    repo = "glow";
> +    rev = "a04f283f73258f253d5002554ca21da99534f996";
> +    sha256 = "1np33p74rbb6rm89sjrqqxaya7hmgbswqwjjpbsrv44cp8biy6cb";
> +    };
> +  postInstall = ''

```suggestion
    };

  postInstall = ''
```
