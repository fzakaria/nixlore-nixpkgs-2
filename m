From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] polymc,prismlauncher: replace PolyMC with PrismLauncher
Date: Tue, 18 Oct 2022 17:50:11 +0000
Message-ID: <196624.rc998544151@nixpkgs.nixlore.dev>
In-Reply-To: <196624.patch.290d7b281960@nixpkgs.nixlore.dev>
References: <196624@nixpkgs.nixlore.dev> <196624.patch.290d7b281960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196624#discussion_r998544151
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/default.nix b/pkgs/games/prismlauncher/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +    repo = "libnbtplusplus";
> +    rev = "v2.5";
> +    sha256 = "sha256-4PHKPbWIWAy9ym25M4SnllTkrqnR+g/0AOqyMBZcdX4=";
> +  };
> +in
> +  stdenv.mkDerivation {
> +    pname = "prismlauncher";
> +    version = builtins.substring 0 7 rev;

Current convention for builds from head with no version is unstable-date.
```suggestion
    version = "unstable-2022-10-18";
```
