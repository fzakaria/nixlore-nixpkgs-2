From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irpf: init at 2022-1.0
Date: Tue, 08 Mar 2022 22:59:45 +0000
Message-ID: <163352.rc822146139@nixpkgs.nixlore.dev>
In-Reply-To: <163352.rc822112482@nixpkgs.nixlore.dev>
References: <163352@nixpkgs.nixlore.dev> <163352.rc822112482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163352#discussion_r822146139
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/finance/irpf/default.nix b/pkgs/applications/finance/irpf/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    mkdir "$out/bin"
> +    BASEDIR="$out/share/${pname}"
> +
> +    cp -r help lib lib-modulos "$BASEDIR"
> +
> +    install -Dm755 irpf.jar "$BASEDIR/${pname}.jar"
> +    install -Dm644 Leia-me.htm offline.png online.png pgd-updater.jar "$BASEDIR"
> +

haha, I actually discovered it by accident.
