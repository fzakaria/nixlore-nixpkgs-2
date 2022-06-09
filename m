From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite-cursors: init at 2021-11-26
Date: Thu, 09 Jun 2022 13:17:31 +0000
Message-ID: <175959.rc893491066@nixpkgs.nixlore.dev>
In-Reply-To: <175959.patch.952eaec4f963@nixpkgs.nixlore.dev>
References: <175959@nixpkgs.nixlore.dev> <175959.patch.952eaec4f963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175959#discussion_r893491066
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/graphite-cursors/default.nix b/pkgs/data/icons/graphite-cursors/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    bc
> +  ];
> +
> +  buildPhase = ''
> +    for variant in dark dark-nord light light-nord; do
> +    # https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/fonts/emojione/default.nix#L16
> +      HOME="$NIX_BUILD_ROOT" ./build.sh
> +    done

```suggestion
    done
    runHook postBuild
```
