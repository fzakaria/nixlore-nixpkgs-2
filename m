From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dgen: init at 1.33
Date: Wed, 09 Dec 2020 02:21:51 +0000
Message-ID: <106359.rc538954568@nixpkgs.nixlore.dev>
In-Reply-To: <106359.rc538918427@nixpkgs.nixlore.dev>
References: <106359@nixpkgs.nixlore.dev> <106359.rc538918427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106359#discussion_r538954568
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dgen-sdl/default.nix b/pkgs/misc/emulators/dgen-sdl/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +      - VGM dumping
> +    '';
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ AndersonTorres ];
> +    platforms = with platforms; unix;
> +  };
> +}
> +# TODO: handle configure options

`dgen` has some interesting options, as building debuggers and emulating some extra processors.

I don know what is the better approach here: using a `config` parameter (with many `enable` subparameters) or directly listing possibilites as `enableDebugger, enableCoProcessor` etc.

Anyway, at least it runs Sonic!
