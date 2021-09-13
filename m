From: "charlieshanley" <charlieshanley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] update blink and add related tool sipclients3
Date: Mon, 13 Sep 2021 16:17:44 +0000
Message-ID: <136924.rc707488601@nixpkgs.nixlore.dev>
In-Reply-To: <136924.rc706661872@nixpkgs.nixlore.dev>
References: <136924@nixpkgs.nixlore.dev> <136924.rc706661872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136924#discussion_r707488601
X-GitHub-Login: charlieshanley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python3-sipsimple/default.nix b/pkgs/development/python-modules/python3-sipsimple/default.nix
> @@ -0,0 +1,130 @@
> [...]
> +      rev = "8271220956f7d76ed467398329530efa4546666a";
> +      sha256 = "sha256-eDCJHb4RphsykDpt5rCjz/GijfhbBLMLwRUhD4hRc5I=";
> +    };
> +
> +  prePatch = ''
> +    pushd deps
> +    cp -r ${pjsip-src} ./pjproject-2.10 --no-preserve mode
> +    cp -r ./pjproject-2.10 ./pjsip

Done.
