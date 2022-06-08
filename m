From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] photoprism: init at 220302-0059f429
Date: Wed, 08 Jun 2022 15:24:30 +0000
Message-ID: <170953.rc892527787@nixpkgs.nixlore.dev>
In-Reply-To: <170953.rc891929789@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev> <170953.rc891929789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953#discussion_r892527787
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/photoprism/frontend.nix b/pkgs/servers/photoprism/frontend.nix
> @@ -0,0 +1,48 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir $out
> +    cp -r assets $out/

Do we need to wrap to change the environment variable?
