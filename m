From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Thu, 08 Jul 2021 15:04:47 +0000
Message-ID: <123287.rc666280171@nixpkgs.nixlore.dev>
In-Reply-To: <123287.patch.090000c06422@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.patch.090000c06422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r666280171
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/durden/default.nix b/pkgs/desktops/durden/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir --parents $out/bin $out/share/${pname}
> +
> +    # Copy appl's source
> +    cp --recursive ./durden/* $out/share/${pname}/

```suggestion
    mkdir -p $out/bin $out/share/${pname}

    # Copy appl's source
    cp -r ./durden/* $out/share/${pname}/
```
