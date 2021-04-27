From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bpython: fix build
Date: Tue, 27 Apr 2021 20:58:40 +0000
Message-ID: <120909.rc621595807@nixpkgs.nixlore.dev>
In-Reply-To: <120909.rc621504314@nixpkgs.nixlore.dev>
References: <120909@nixpkgs.nixlore.dev> <120909.rc621504314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120909#discussion_r621595807
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cwcwidth/default.nix b/pkgs/development/python-modules/cwcwidth/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cython ];
> +
> +  meta = with lib; {
> +    description = "Python bindings for wc(s)width";
> +    homepage = "https://github.com/sebastinas/cwcwidth";
> +    license = licenses.mit;

Done
