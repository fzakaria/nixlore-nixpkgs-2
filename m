From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pyrainbird: 0.7.1 -> 1.1.0
Date: Mon, 23 Jan 2023 00:21:54 +0000
Message-ID: <209469.rc1083574511@nixpkgs.nixlore.dev>
In-Reply-To: <209469.patch.24b9734763fd@nixpkgs.nixlore.dev>
References: <209469@nixpkgs.nixlore.dev> <209469.patch.24b9734763fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209469#discussion_r1083574511
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrainbird/default.nix b/pkgs/development/python-modules/pyrainbird/default.nix
> @@ -14,16 +15,16 @@
> [...]
>    src = fetchFromGitHub {
> -    owner = "jbarrancos";
> +    owner = "allenporter";
>      repo = pname;
> -    rev = version;
> -    hash = "sha256-pN/QILpXJoQAccB7CSDLxCDYfijf/VJbYw+NRUI4kvs=";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-qAFc1LPGG8O46He2cjhs567yqaZy7d5CMeDH/sqnriw=";

```
error: hash mismatch in fixed-output derivation '/nix/store/cijrkk8xld0b1ymk42zcrwx527p5n7ns-source.drv':
         specified: sha256-qAFc1LPGG8O46He2cjhs567yqaZy7d5CMeDH/sqnriw=
            got:    sha256-Jh34Gn+kp6/8q4iVpPzQpFC2qFSKtJtnDbPmY7wP5y0=
````

Will fix the hash with the next home-assistant bump.
