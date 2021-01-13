From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytmx: 3.22.0 -> 3.24.0
Date: Wed, 13 Jan 2021 10:01:19 +0000
Message-ID: <109259.rc556399702@nixpkgs.nixlore.dev>
In-Reply-To: <109259.rc556382457@nixpkgs.nixlore.dev>
References: <109259@nixpkgs.nixlore.dev> <109259.rc556382457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109259#discussion_r556399702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytmx/default.nix b/pkgs/development/python-modules/pytmx/default.nix
> @@ -1,21 +1,25 @@
> [...]
>    };
>  
>    propagatedBuildInputs = [ pygame pyglet pysdl2 six ];
>  
>    checkPhase = ''
> -    python -m unittest tests.pytmx.test_pytmx
> +    # Change into the test directory due to a relative resource path.
> +    cd tests/pytmx

> I tried the `pytestCheckHook` thingy

It is a hook not a thingy.
