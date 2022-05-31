From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popcorntime: init at 0.4.9
Date: Tue, 31 May 2022 13:14:57 +0000
Message-ID: <168121.rc885623344@nixpkgs.nixlore.dev>
In-Reply-To: <168121.rc885561959@nixpkgs.nixlore.dev>
References: <168121@nixpkgs.nixlore.dev> <168121.rc885561959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168121#discussion_r885623344
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/popcorntime/default.nix b/pkgs/applications/video/popcorntime/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    src = fetchurl {
> +      url = "https://dl.nwjs.io/v${version}/nwjs-v${version}-linux-x64.tar.gz";
> +      sha256 = "sha256-LUs6wfQkpW8zH6WQOTcxSVOFGbQGtNg9EuiYGCsI3SQ=";
> +    };
> +  });
> +
> +
> +in (import ./node.nix {

I‘ll have a look, tried it already but it didn‘t work https://github.com/NixOS/nixpkgs/pull/168121#issuecomment-1095283261
