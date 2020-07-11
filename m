From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbenv: init at 1.1.2
Date: Sat, 11 Jul 2020 13:17:22 +0000
Message-ID: <89433.rc453194170@nixpkgs.nixlore.dev>
In-Reply-To: <89433.patch.5d1f37f65d85@nixpkgs.nixlore.dev>
References: <89433@nixpkgs.nixlore.dev> <89433.patch.5d1f37f65d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89433#discussion_r453194170
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/rbenv/default.nix b/pkgs/development/ruby-modules/rbenv/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  	${bash}/bin/bash src/configure
> +  	make -C src
> +  '';
> +
> +  # This overrides the shell code that is run during the installPhase.
> +  # By default; this runs `make install`.
> +  # The install phase will fail if there is no makefile; so it is the
> +  # best choice to replace with our custom code.

Not necessary:

```suggestion
```
