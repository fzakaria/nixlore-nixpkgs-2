From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iortcw: init at 1.51c
Date: Mon, 26 Oct 2020 09:55:53 +0000
Message-ID: <100485.rc511838355@nixpkgs.nixlore.dev>
In-Reply-To: <100485@nixpkgs.nixlore.dev>
References: <100485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100485#discussion_r511838355
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/iortcw/bare.nix b/pkgs/games/iortcw/bare.nix
> @@ -0,0 +1,52 @@
> [...]
> +    "USE_OPENAL_DLOPEN=0" "USE_CURL_DLOPEN=0"
> +  ];
> +
> +  installTargets = [ "copyfiles" ];
> +
> +  buildInputs = [
> +    opusfile libogg SDL2 freetype libjpeg openal
> +    curl

```suggestion
    opusfile libogg SDL2 freetype libjpeg openal curl
```
