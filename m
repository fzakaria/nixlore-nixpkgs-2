From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312: init at 3.12.0a2
Date: Mon, 28 Nov 2022 22:38:46 +0000
Message-ID: <203468.rc1034121966@nixpkgs.nixlore.dev>
In-Reply-To: <203468.r1196646684@nixpkgs.nixlore.dev>
References: <203468@nixpkgs.nixlore.dev> <203468.r1196646684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203468#discussion_r1034121966
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -185,6 +185,7 @@ mapAliases ({
>    repeated_test = repeated-test; # added 2022-11-15
>    requests_oauthlib = requests-oauthlib; # added 2022-02-12
>    requests_toolbelt = requests-toolbelt; # added 2017-09-26
> +  rig = throw "riq has been removed because it failed to build and is unmaintained and unsupported on recent python versions"; # added 2022-11-28

Nitpicks:
- `riq` => `rig`
- `recent python versions` => `python > 3.5`
