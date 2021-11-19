From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oil: compile from source
Date: Fri, 19 Nov 2021 12:38:45 +0000
Message-ID: <146419.rc753157593@nixpkgs.nixlore.dev>
In-Reply-To: <146419.rc752433219@nixpkgs.nixlore.dev>
References: <146419@nixpkgs.nixlore.dev> <146419.rc752433219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146419#discussion_r753157593
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/oil/default.nix b/pkgs/shells/oil/default.nix
> @@ -1,42 +1,163 @@
> [...]
> +    build/dev.sh yajl-release
> +    build/prepare.sh configure
> +    build/prepare.sh build-python
> +    build/dev.sh all
> +  '';
> +  buildPhase = ''
> +    make _bin/oil.ovm-dbg
> +    make _release/oil.tar

Thank you!
