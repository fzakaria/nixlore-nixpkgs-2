From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dgen: init at 1.33
Date: Wed, 09 Dec 2020 00:46:19 +0000
Message-ID: <106359.rc538918427@nixpkgs.nixlore.dev>
In-Reply-To: <106359.patch.18c386ead118@nixpkgs.nixlore.dev>
References: <106359@nixpkgs.nixlore.dev> <106359.patch.18c386ead118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106359#discussion_r538918427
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

What happens with the TODO?
