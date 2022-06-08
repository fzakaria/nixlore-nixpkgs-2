From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] photoprism: init at 220302-0059f429
Date: Wed, 08 Jun 2022 15:01:51 +0000
Message-ID: <170953.rc892499969@nixpkgs.nixlore.dev>
In-Reply-To: <170953.rc891930996@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev> <170953.rc891930996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953#discussion_r892499969
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/photoprism/default.nix b/pkgs/servers/photoprism/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,assets}
> +    # install backend
> +    cp ${backend}/bin/photoprism $out/bin/photoprism
> +    # install frontend
> +    cp -r ${frontend}/assets $out/

Sure thing, should work just as well.
