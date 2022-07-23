From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Hedgedoc/update installation procedure
Date: Sat, 23 Jul 2022 23:08:02 +0000
Message-ID: <182607.rc928173803@nixpkgs.nixlore.dev>
In-Reply-To: <182607.patch.ba2fe3dc3412@nixpkgs.nixlore.dev>
References: <182607@nixpkgs.nixlore.dev> <182607.patch.ba2fe3dc3412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182607#discussion_r928173803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/hedgedoc/default.nix b/pkgs/servers/web-apps/hedgedoc/default.nix
> @@ -73,15 +73,15 @@ mkYarnPackage rec {
> [...]
>  
>      pushd node_modules/esbuild
>      rm bin/esbuild
>      ln -s ${lib.getBin esbuild-hedgedoc}/bin/esbuild bin/
>      popd
>  
> -    npm run build
> +    yarn build

This basically runs the same build script and should be noop.
