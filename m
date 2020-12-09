From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dgen: init at 1.33
Date: Wed, 09 Dec 2020 05:05:09 +0000
Message-ID: <106359.rc539008424@nixpkgs.nixlore.dev>
In-Reply-To: <106359.rc538918427@nixpkgs.nixlore.dev>
References: <106359@nixpkgs.nixlore.dev> <106359.rc538918427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106359#discussion_r539008424
X-GitHub-Login: SuperSandro2000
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

> directly listing possibilites as enableDebugger, enableCoProcessor etc.

That is what I saw so far for packages. A config parameter is only used for modules.
