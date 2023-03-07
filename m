From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] decker: init at 1.31
Date: Tue, 07 Mar 2023 09:11:29 +0000
Message-ID: <206472.rc1127561306@nixpkgs.nixlore.dev>
In-Reply-To: <206472.rc1125641506@nixpkgs.nixlore.dev>
References: <206472@nixpkgs.nixlore.dev> <206472.rc1125641506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206472#discussion_r1127561306
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/decker/default.nix b/pkgs/applications/misc/decker/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm0755 ./c/build/lilt -t $out/bin
> +    install -Dm0755 ./c/build/decker -t $out/bin
> +    install -Dm0644 ./syntax/vim/ftdetect/lil.vim -t $out/etc/xdg/vim/ftdetect
> +    install -Dm0644 ./syntax/vim/syntax/lil.vim -t $out/etc/xdg/vim/syntax

Done.
