From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apple-color-emoji: init at unstable-2020-04-13
Date: Mon, 24 Aug 2020 12:16:15 +0000
Message-ID: <94125.rc475556406@nixpkgs.nixlore.dev>
In-Reply-To: <94125.rc475267326@nixpkgs.nixlore.dev>
References: <94125@nixpkgs.nixlore.dev> <94125.rc475267326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94125#discussion_r475556406
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/apple-color-emoji/default.nix b/pkgs/data/fonts/apple-color-emoji/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  dontConfigure = true;
> +
> +  nativeBuildInputs = [ python zopfli pngquant imagemagick which ];
> +
> +  enableParallelBuilding = true;
> +
> +  patchPhase = ''
> +    substituteInPlace Makefile --replace 'HOME/.local/' 'out/'

Thanks! So, should I wait for PR merge and make changes after that?
