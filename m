From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytensor: 3.3.8 -> 3.4.1; python3Packages.pymc: 6.4.0 -> 6.5.0
Date: Sat, 12 Dec 2026 20:12:52 +0000
Message-ID: <599144.rc4900401061@nixpkgs.nixlore.dev>
In-Reply-To: <599144.patch.08b6b248c65b@nixpkgs.nixlore.dev>
References: <599144@nixpkgs.nixlore.dev> <599144.patch.08b6b248c65b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599144#discussion_r4900401061
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212201252.ZSCYow-JsUJLW7G-izo3OYKPZd42Gsl-MPOkbai__UE@z>

> diff --git a/pkgs/development/python-modules/pymc/default.nix b/pkgs/development/python-modules/pymc/default.nix
> @@ -24,14 +24,14 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "pymc-devs";
>      repo = "pymc";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-81/9vKHsuK9MF2MquMxZZsHO7GKCIQpJwrPYyGz6ar0=";
> +    hash = "sha256-+4GYI7nQFgRSzE+sqg0E4hr4B1Bqywk7+3YvwRDjRNM=";

error: hash mismatch in fixed-output derivation '/nix/store/pl09z7r616s9i65skxiibh0vqhji383c-source.drv':
         specified: sha256-+4GYI7nQFgRSzE+sqg0E4hr4B1Bqywk7+3YvwRDjRNM=
            got:    sha256-V6zTwg497J/F78wRb9y/1EJ4+HwJrm2rDr8/fqNQJTo=
