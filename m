From: "danjujan" <danjujan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pineflash: init at 0.5.4
Date: Sat, 04 May 2024 20:07:11 +0000
Message-ID: <243312.rc1590116161@nixpkgs.nixlore.dev>
In-Reply-To: <243312.patch.5ad3090adc4e@nixpkgs.nixlore.dev>
References: <243312@nixpkgs.nixlore.dev> <243312.patch.5ad3090adc4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243312#discussion_r1590116161
X-GitHub-Login: danjujan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pineflash/package.nix b/pkgs/by-name/pi/pineflash/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  pname = "pineflash";
> +  version = "0.5.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "Spagett1";
> +    repo = "PineFlash";
> +    rev = version;
> +    hash = "sha256-4izfxApaCLbetZmMMKZIAknb+88B7z2WO+sBafehKHI=";

```suggestion
    hash = "sha256-4tcwEok36vuXbtlZNUkLNw1kHFQPBEJM/gWRhRWNLPg=";
```
