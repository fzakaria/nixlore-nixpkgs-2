From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: Add fishEnvPreInit option
Date: Fri, 05 Feb 2021 02:16:46 +0000
Message-ID: <111978.rc570675097@nixpkgs.nixlore.dev>
In-Reply-To: <111978.rc570670913@nixpkgs.nixlore.dev>
References: <111978@nixpkgs.nixlore.dev> <111978.rc570670913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111978#discussion_r570675097
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -16,11 +16,21 @@
> [...]
>  
>  , runCommand
>  , writeText
>  , nixosTests
>  , useOperatingSystemEtc ? true
> +  # An optional string containing Fish code that initializes the environment.
> +  # This is run at the very beginning of initialization. If it sets $NIX_PROFILES
> +  # then Fish will use that configure its function, completion, and conf.d paths.

Oops! Force-pushed, thanks
