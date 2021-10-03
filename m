From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] added Kodi elementum plugin(binary)
Date: Sun, 03 Oct 2021 15:51:52 +0000
Message-ID: <140386.rc720848020@nixpkgs.nixlore.dev>
In-Reply-To: <140386.patch.1b3f31f56ed1@nixpkgs.nixlore.dev>
References: <140386@nixpkgs.nixlore.dev> <140386.patch.1b3f31f56ed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140386#discussion_r720848020
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-packages/elementum/default.nix b/pkgs/applications/video/kodi-packages/elementum/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  patchPhase = ''
> +    rm Makefile
> +  '';
> +
> +  buildPHase = ":";
> +
> +  installPhase = ''

I think you can make the built-in `installPhase` work 🤔

https://github.com/NixOS/nixpkgs/blob/9bc0b2f7912fcc2765caffbdb0cfd8242a9e4cfc/pkgs/applications/video/kodi/build-kodi-addon.nix#L13
