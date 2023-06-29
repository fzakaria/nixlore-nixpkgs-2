From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rc-9front: init at unstable-2022-11-01
Date: Thu, 29 Jun 2023 14:12:42 +0000
Message-ID: <240232.rc1246680575@nixpkgs.nixlore.dev>
In-Reply-To: <240232.patch.635fd5f1610d@nixpkgs.nixlore.dev>
References: <240232@nixpkgs.nixlore.dev> <240232.patch.635fd5f1610d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240232#discussion_r1246680575
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/rc-9front/default.nix b/pkgs/shells/rc-9front/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  buildPhase = ''
> +    make PREFIX=$out
> +  '';
> +
> +  installPhase = ''
> +    install -Dm755 -t $out/bin/ rc
> +    install -Dm644 -t $out/man/man1/ rc.1

```suggestion
    installManPage rc.1
```
