From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prefetch-npm-deps: add support for NIX_NPM_TOKENS env var
Date: Mon, 11 Sep 2023 15:22:45 +0000
Message-ID: <251066.rc1321719747@nixpkgs.nixlore.dev>
In-Reply-To: <251066.rc1321715627@nixpkgs.nixlore.dev>
References: <251066@nixpkgs.nixlore.dev> <251066.rc1321715627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251066#discussion_r1321719747
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/default.nix b/pkgs/build-support/node/fetch-npm-deps/default.nix
> @@ -165,7 +165,7 @@
>  
>        dontInstall = true;
>  
> -      impureEnvVars = lib.fetchers.proxyImpureEnvVars;
> +      impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [ "NIX_NPM_TOKENS" ];

Yeah, I agree that's a good idea. I'll do that when I'm next at my computer. Thank you!

I _should_ also add it to the tooling docs, so maybe I'll do that too
