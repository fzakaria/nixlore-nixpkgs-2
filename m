From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irpf: init at 2022-1.0
Date: Tue, 08 Mar 2022 19:10:27 +0000
Message-ID: <163352.rc821983857@nixpkgs.nixlore.dev>
In-Reply-To: <163352.patch.899f1131d406@nixpkgs.nixlore.dev>
References: <163352@nixpkgs.nixlore.dev> <163352.patch.899f1131d406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163352#discussion_r821983857
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/finance/irpf/default.nix b/pkgs/applications/finance/irpf/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    cp -rf lib "$BASEDIR/"
> +    cp -rf lib-modulos "$BASEDIR/"
> +
> +    install -Dm755 irpf.jar "$BASEDIR/${pname}.jar"
> +    install -Dm644 Leia-me.htm "$BASEDIR/"
> +    install -Dm644 offline.png "$BASEDIR/"
> +    install -Dm644 online.png "$BASEDIR/"
> +    install -Dm644 pgd-updater.jar "$BASEDIR/"

```suggestion
    install -Dm644 Leia-me.htm offline.png online.png pgd-updater "$BASEDIR"
```
(btw, i dont think trailing `/`'s matter here)
