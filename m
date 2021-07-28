From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mlvwm: init at 0.9.3
Date: Wed, 28 Jul 2021 12:31:58 +0000
Message-ID: <131576.rc678255541@nixpkgs.nixlore.dev>
In-Reply-To: <131576.patch.39f65ee33dd0@nixpkgs.nixlore.dev>
References: <131576@nixpkgs.nixlore.dev> <131576.patch.39f65ee33dd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131576#discussion_r678255541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/mlvwm/default.nix b/pkgs/applications/window-managers/mlvwm/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  };
> +
> +  buildInputs = [ gccmakedep libX11 libXext libXpm imake ];
> +
> +  buildPhase = ''
> +    cd man && xmkmf && cd -
> +    cd sample_rc && xmkmf && cd -
> +    cd mlvwm && xmkmf && cd -

```suggestion
    (cd man && xmkmf)
    (cd sample_rc && xmkmf)
    (cd mlvwm && xmkmf)
```
