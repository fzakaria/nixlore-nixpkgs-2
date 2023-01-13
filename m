From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vvvvvv: init at 2.3.6
Date: Fri, 13 Jan 2023 12:16:19 +0000
Message-ID: <176140.rc1069356268@nixpkgs.nixlore.dev>
In-Reply-To: <176140.rc1069232669@nixpkgs.nixlore.dev>
References: <176140@nixpkgs.nixlore.dev> <176140.rc1069232669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176140#discussion_r1069356268
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vvvvvv/default.nix b/pkgs/games/vvvvvv/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    })
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    install -m755 VVVVVV $out/bin/${pname}

Same as above.
```suggestion
    install -Dm755 VVVVVV $out/bin/${pname}
```
