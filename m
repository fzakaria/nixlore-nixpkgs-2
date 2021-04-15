From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mikutter: 4.0.0 -> 4.1.4
Date: Thu, 15 Apr 2021 17:41:48 +0000
Message-ID: <119454.rc614270658@nixpkgs.nixlore.dev>
In-Reply-To: <119454.rc613590870@nixpkgs.nixlore.dev>
References: <119454@nixpkgs.nixlore.dev> <119454.rc613590870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119454#discussion_r614270658
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/mikutter/default.nix b/pkgs/applications/networking/instant-messengers/mikutter/default.nix
> @@ -1,82 +1,109 @@
> [...]
> -# mv mikutter/* .
> -# rm mikutter.4.0.0.tar.gz
> -# rm gemset.nix Gemfile.lock; nix-shell -p bundler bundix --run 'bundle lock && bundix'
> +let
> +  version = "4.1.4";
>  
> +  gems = bundlerEnv {
> +    name = "mikutter-${version}-gems";

Fixed.
