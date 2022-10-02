From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: init at 3.5.3.223
Date: Sun, 02 Oct 2022 20:22:45 +0000
Message-ID: <194081.rc985291455@nixpkgs.nixlore.dev>
In-Reply-To: <194081.r1127688586@nixpkgs.nixlore.dev>
References: <194081@nixpkgs.nixlore.dev> <194081.r1127688586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194081#discussion_r985291455
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hmcl/default.nix b/pkgs/games/hmcl/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    categories = [ "Game" ];
> +  };
> +
> +  desktopItems = [ desktopItem ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/opt/hmcl

This is the standard, see the [java section](https://nixos.org/manual/nixpkgs/stable/#sec-language-java) of the nixpkgs manual.
```suggestion
    mkdir -p $out/share/java
```
