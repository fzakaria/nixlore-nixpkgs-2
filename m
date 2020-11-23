From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tautulli: 2.2.4 -> 2.6.1
Date: Mon, 23 Nov 2020 08:41:17 +0000
Message-ID: <104496.rc528540062@nixpkgs.nixlore.dev>
In-Reply-To: <104496.patch.fdad84f0922f@nixpkgs.nixlore.dev>
References: <104496@nixpkgs.nixlore.dev> <104496.patch.fdad84f0922f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104496#discussion_r528540062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tautulli/default.nix b/pkgs/servers/tautulli/default.nix
> @@ -1,54 +1,48 @@
> [...]
>  
> -  buildPhase = ":";
> +  doBuild = false;
>  
>    installPhase = ''
> -    mkdir -p $out
> -    cp -R * $out/
> +    mkdir -p $out/{bin,libexec/tautulli}

```suggestion
    mkdir -p $out/bin $out/libexec/tautulli
```

Small nitpick to increase readability.
