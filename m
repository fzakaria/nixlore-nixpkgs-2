From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ags: init at 3.5.0.30
Date: Sun, 21 Mar 2021 04:05:45 +0000
Message-ID: <114190.rc598217134@nixpkgs.nixlore.dev>
In-Reply-To: <114190.patch.39ceef0089a6@nixpkgs.nixlore.dev>
References: <114190@nixpkgs.nixlore.dev> <114190.patch.39ceef0089a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114190#discussion_r598217134
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ags/default.nix b/pkgs/games/ags/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    cp -a $libTheora _deps/theora_content-src
> +    chmod -R +w _deps/allegro_content-src
> +    chmod -R +w _deps/ogg_content-src
> +    chmod -R +w _deps/vorbis_content-src
> +    chmod -R +w _deps/theora_content-src
> +  '';
> +
> +  enableParallelBuilding = true;

```suggestion
```

set by cmake.
