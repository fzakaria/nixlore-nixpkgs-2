From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.meshcat: init at 0.3.2
Date: Wed, 04 Jan 2023 01:00:40 +0000
Message-ID: <206315.rc1061064701@nixpkgs.nixlore.dev>
In-Reply-To: <206315.rc1060997594@nixpkgs.nixlore.dev>
References: <206315@nixpkgs.nixlore.dev> <206315.rc1060997594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206315#discussion_r1061064701
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meshcat/default.nix b/pkgs/development/python-modules/meshcat/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    numpy
> +    tornado
> +    pyzmq
> +    pyngrok
> +    pillow
> +  ];
> +
> +  # requires a running server

In fact, a [MeshCat viewer](https://github.com/rdeits/meshcat/#meshcat).
