From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty-themes: init at unstable-2022-01-01
Date: Mon, 07 Feb 2022 00:13:35 +0000
Message-ID: <153505.rc800254005@nixpkgs.nixlore.dev>
In-Reply-To: <153505.patch.aae194d8b236@nixpkgs.nixlore.dev>
References: <153505@nixpkgs.nixlore.dev> <153505.patch.aae194d8b236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153505#discussion_r800254005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/kitty-themes/default.nix b/pkgs/misc/kitty-themes/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  installPhase = ''
> +    # copy theme manifest
> +    mkdir -p $out
> +    mv themes.json $out
> +
> +    # copy themes
> +    mkdir -p $out/themes
> +    mv themes/*.conf $out/themes

```suggestion
    mkdir -p $out/themes
    mv themes.json $out
    mv themes/*.conf $out/themes
```
