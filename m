From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nanoemoji: init at 0.15.1
Date: Mon, 17 Jul 2023 17:57:21 +0000
Message-ID: <243967.rc1265720593@nixpkgs.nixlore.dev>
In-Reply-To: <243967.rc1265657561@nixpkgs.nixlore.dev>
References: <243967@nixpkgs.nixlore.dev> <243967.rc1265657561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243967#discussion_r1265720593
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ninja/default.nix b/pkgs/development/python-modules/ninja/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  };
> +  patches = [
> +    # make sure cmake doesn't try to download the ninja sources
> +    ./no-download.patch
> +  ];
> +
> +  # see NinjaUrls.cmake
> +  ninja_src = fetchurl {

I've added a check based on the hash
