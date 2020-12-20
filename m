From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] MediaElch: init at 2.8.2
Date: Sun, 20 Dec 2020 22:37:23 +0000
Message-ID: <107270.rc546446264@nixpkgs.nixlore.dev>
In-Reply-To: <107270.patch.d130a65903b6@nixpkgs.nixlore.dev>
References: <107270@nixpkgs.nixlore.dev> <107270.patch.d130a65903b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107270#discussion_r546446264
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mediaelch/default.nix b/pkgs/applications/misc/mediaelch/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig qmake ];
> +
> +  buildInputs = [ curl libmediainfo libzen ffmpeg qtbase qtdeclarative qtmultimedia ];
> +
> +  enableParallelBuilding = true;
> +

```suggestion
```

This is automatically set by qmake.
