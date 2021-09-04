From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jedi 2020-08-06 -> 0.18.0
Date: Sat, 04 Sep 2021 19:15:43 +0000
Message-ID: <133636.rc702318724@nixpkgs.nixlore.dev>
In-Reply-To: <133636.rc693334937@nixpkgs.nixlore.dev>
References: <133636@nixpkgs.nixlore.dev> <133636.rc693334937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133636#discussion_r702318724
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jedi/default.nix b/pkgs/development/python-modules/jedi/default.nix
> @@ -1,34 +1,36 @@
> [...]
>    propagatedBuildInputs = [ parso ];
>  
> -  checkPhase = ''
> -    LC_ALL="en_US.UTF-8" py.test test
> -  '';
> -
> -  # tox required for tests: https://github.com/davidhalter/jedi/issues/808
> +  # NOTE(breakds): There are 21 tests among ~ 4000 of them failing at

Sure, will try to disable them precisely. I am running into other problems that this PR breaks some other packages. Let me try to fix them.
