From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mikutter: 4.0.0 -> 4.1.4
Date: Thu, 15 Apr 2021 17:42:19 +0000
Message-ID: <119454.rc614270982@nixpkgs.nixlore.dev>
In-Reply-To: <119454.rc613590911@nixpkgs.nixlore.dev>
References: <119454@nixpkgs.nixlore.dev> <119454.rc613590911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119454#discussion_r614270982
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/mikutter/default.nix b/pkgs/applications/networking/instant-messengers/mikutter/default.nix
> @@ -1,82 +1,109 @@
> [...]
> -# find . -not -name Gemfile -exec rm {} \;
> -# find . -type d -exec rmdir -p --ignore-fail-on-non-empty {} \;
> -# cd ..
> -# mv mikutter/* .
> -# rm mikutter.4.0.0.tar.gz
> -# rm gemset.nix Gemfile.lock; nix-shell -p bundler bundix --run 'bundle lock && bundix'
> +let
> +  version = "4.1.4";

Fixed.
