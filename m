From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] listadmin: init at 2.73
Date: Thu, 12 Aug 2021 09:47:31 +0000
Message-ID: <133596.rc687559916@nixpkgs.nixlore.dev>
In-Reply-To: <133596.rc687514056@nixpkgs.nixlore.dev>
References: <133596@nixpkgs.nixlore.dev> <133596.rc687514056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133596#discussion_r687559916
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/listadmin/default.nix b/pkgs/applications/networking/listadmin/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  buildPhase = ''
> +    true
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share/man/man1
> +    install -m 755 listadmin.pl $out/bin/listadmin
> +    gzip -c listadmin.1 > $out/share/man/man1/listadmin.1.gz

PR in https://github.com/NixOS/nixpkgs/pull/133605
